From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Wed, 23 Oct 2024 15:42:20 +0000
Message-ID: <350654.r2389248898@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#pullrequestreview-2389248898
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

From my experience, having `versionCheckHook` in `nativeInstallCheckInputs` is not working when using `buildPythonPackage`.
You have to move it to `nativeCheckInputs`.

Feel free to try messing up the `--version` flag first for instance (to ensure whether it works or not).

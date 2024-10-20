From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garble: fix build
Date: Sun, 20 Oct 2024 17:23:38 +0000
Message-ID: <345252.r2380618346@nixpkgs.nixlore.dev>
In-Reply-To: <345252@nixpkgs.nixlore.dev>
References: <345252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345252#pullrequestreview-2380618346
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Does this program provides an executable ?
If so, please add its name to `meta.mainProgram`.

Also, in this case, you could add `versionCheckHook` to `nativeCheckInputs` (along with `versionCheckProgramArg = [ "--version" ];`.

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-lsp: init at 0.1.0
Date: Thu, 26 Jun 2025 06:47:54 +0000
Message-ID: <420044.r2960867750@nixpkgs.nixlore.dev>
In-Reply-To: <420044@nixpkgs.nixlore.dev>
References: <420044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420044#pullrequestreview-2960867750
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
Indeed, the `versionCheckHook` will run `systemd-lsp --version` and ensure that `"${version}"` is present in the output.
Let's wait for some feedback on your PR.

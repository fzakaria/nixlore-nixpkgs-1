From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rescript-language-server: init at 1.62.0
Date: Sun, 02 Mar 2025 20:53:53 +0000
Message-ID: <379703.c2692902708@nixpkgs.nixlore.dev>
In-Reply-To: <379703@nixpkgs.nixlore.dev>
References: <379703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379703#issuecomment-2692902708
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait:
```
- Attribute `pkgs.rescript-editor-analysis` is a new top-level package using `pkgs.callPackage ./pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix { /* ... */ }`.
```

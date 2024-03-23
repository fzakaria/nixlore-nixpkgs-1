From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.hbenl.vscode-test-explorer: init at 2.21.1
Date: Sat, 23 Mar 2024 23:03:08 +0000
Message-ID: <298390.rc1536705034@nixpkgs.nixlore.dev>
In-Reply-To: <298390.patch.7ab1a0dd4562@nixpkgs.nixlore.dev>
References: <298390@nixpkgs.nixlore.dev> <298390.patch.7ab1a0dd4562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298390#discussion_r1536705034
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2114,6 +2114,22 @@ let
> [...]
> +        mktplcRef = {
> +          name = "vscode-test-explorer";
> +          publisher = "hbenl";
> +          version = "2.21.1";
> +          sha256 = "sha256-fHyePd8fYPt7zPHBGiVmd8fRx+IM3/cSBCyiI/C0VAg=";
> +        };
> +        meta = {
> +          license = lib.licenses.mit;

```suggestion
          license = lib.licenses.mit;
```
Please follow alphabetical order in the attrs.
Meta fields aren't alphabetically ordered, because broken is always last. (It will work here.)

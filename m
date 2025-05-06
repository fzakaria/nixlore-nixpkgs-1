From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhue-cli: init at 0.18
Date: Tue, 06 May 2025 15:14:51 +0000
Message-ID: <402853.rc2075700304@nixpkgs.nixlore.dev>
In-Reply-To: <402853.patch.a67742ffb565@nixpkgs.nixlore.dev>
References: <402853@nixpkgs.nixlore.dev> <402853.patch.a67742ffb565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402853#discussion_r2075700304
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openhue-cli/package.nix b/pkgs/by-name/op/openhue-cli/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +buildGoModule (finalAttrs: {
> +  pname = "openhue-cli";
> +  version = "0.16";
> +
> +  src = fetchFromGitHub {
> +    owner = "openhue";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "openhue-cli";
```
- #277994

From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbctl: 0.16 -> 0.17, adoption
Date: Wed, 28 May 2025 17:24:55 +0000
Message-ID: <406002.rc2112405817@nixpkgs.nixlore.dev>
In-Reply-To: <406002.patch.442d5ac1f026@nixpkgs.nixlore.dev>
References: <406002@nixpkgs.nixlore.dev> <406002.patch.442d5ac1f026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406002#discussion_r2112405817
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbctl/package.nix b/pkgs/by-name/sb/sbctl/package.nix
> @@ -57,17 +57,18 @@ buildGoModule rec {
> [...]
> -    maintainers = with maintainers; [
> -      raitobezarius
> -      Scrumplex
> +    license = lib.licenses.mit;
> +    maintainers = [
> +      lib.maintainers.Pokeylooted
> +      lib.maintainers.raitobezarius
> +      lib.maintainers.Scrumplex

```suggestion
    maintainers = with lib.maintainers; [
      Pokeylooted
      raitobezarius
      Scrumplex
```

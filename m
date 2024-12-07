From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] team-list: establish categorization team
Date: Sat, 07 Dec 2024 21:33:00 +0000
Message-ID: <362938.rc1874567120@nixpkgs.nixlore.dev>
In-Reply-To: <362938.rc1874566632@nixpkgs.nixlore.dev>
References: <362938@nixpkgs.nixlore.dev> <362938.rc1874566632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362938#discussion_r1874567120
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -134,6 +134,21 @@ with lib.maintainers;
> [...]
> +  categorization = {
> +    members = [
> +      aleksana
> +      fgaz
> +      getpsyched
> +      lyndeno
> +      natsukium
> +      pyrotelekinetic

I removed @pyrotelekinetic per above, to avoid eval failures. Could you add yourself to `maintainers/maintainer-list.nix`?

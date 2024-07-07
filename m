From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: support JSON secret files in genJqSecretsReplacementSnippet
Date: Sun, 07 Jul 2024 10:17:41 +0000
Message-ID: <325217.rc1667661232@nixpkgs.nixlore.dev>
In-Reply-To: <325217.rc1667658541@nixpkgs.nixlore.dev>
References: <325217@nixpkgs.nixlore.dev> <325217.rc1667658541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325217#discussion_r1667661232
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -206,14 +231,69 @@ utils = rec {
> [...]
> +           {
> +             irrelevant = "not interesting";
> +           }
> +           {
> +             ignored = "ignored attr";
> +             relevant = {
> +               secret = {
> +                 _secret = "/path/to/secret";

Oops, I forgot this, fixed.

From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbound: 0.34.0 -> 0.35.3
Date: Thu, 19 Dec 2024 11:12:21 +0000
Message-ID: <356864.rc1891638502@nixpkgs.nixlore.dev>
In-Reply-To: <356864.patch.3505d1484aab@nixpkgs.nixlore.dev>
References: <356864@nixpkgs.nixlore.dev> <356864.patch.3505d1484aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356864#discussion_r1891638502
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbound-main/package.nix b/pkgs/by-name/up/upbound-main/package.nix
> @@ -0,0 +1,6 @@
> +{
> +  pkgs,
> +}:
> +pkgs.upbound.override {

```suggestion
{
  upbound,
}:
upbound.override {
```

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hipchat: remove
Date: Wed, 06 Dec 2023 15:54:26 +0000
Message-ID: <271569.rc1417575539@nixpkgs.nixlore.dev>
In-Reply-To: <271569.patch.4dcf815a7e44@nixpkgs.nixlore.dev>
References: <271569@nixpkgs.nixlore.dev> <271569.patch.4dcf815a7e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271569#discussion_r1417575539
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -364,6 +364,7 @@ mapAliases ({
>    hepmc = throw "'hepmc' has been renamed to/replaced by 'hepmc2'"; # Converted to throw 2023-09-10
>    hip = throw "'hip' has been removed in favor of 'rocmPackages.clr'"; # Added 2023-10-08
>    hipcc = throw "'hipcc' has been replaced with 'rocmPackages.hipcc'"; # Added 2023-10-08
> +  hipchat = throw "'hipchat' has been discontinued"; # Added 2023-12-02

```suggestion
  hipchat = throw "'hipchat' has been discontinued since 2019; upstream recommends Slack."; # Added 2023-12-02
```

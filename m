From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.sonarr: drop
Date: Mon, 13 Jan 2025 02:06:07 +0000
Message-ID: <373330.rc1912600017@nixpkgs.nixlore.dev>
In-Reply-To: <373330.patch.f15fea45025a@nixpkgs.nixlore.dev>
References: <373330@nixpkgs.nixlore.dev> <373330.patch.f15fea45025a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373330#discussion_r1912600017
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -648,6 +648,7 @@ mapAliases ({
>    smmap2 = throw "smmap2 has been deprecated, use smmap instead."; # added 2020-03-14
>    smpp_pdu = smpp-pdu; # added 2024-03-05
>    somecomfort = throw "somecomfort was removed because Home Assistant switched to aiosomecomfort"; # added 2023-02-01
> +  sonarr = throw "sonarr has been deprecated and removed"; # added 2025-10-13

```suggestion
  sonarr = throw "sonarr has been deprecated and removed"; # added 2025-01-13
```
typo

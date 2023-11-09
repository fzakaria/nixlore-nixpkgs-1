From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: avoid 'simply'
Date: Thu, 09 Nov 2023 09:35:11 +0000
Message-ID: <266434.rc1387728422@nixpkgs.nixlore.dev>
In-Reply-To: <266434.patch.ddf9dc60902b@nixpkgs.nixlore.dev>
References: <266434@nixpkgs.nixlore.dev> <266434.patch.ddf9dc60902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266434#discussion_r1387728422
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1609.section.md b/nixos/doc/manual/release-notes/rl-1609.section.md
> @@ -46,7 +46,7 @@ When upgrading from a previous release, please be aware of the following incompa
>  
>  Other notable improvements:
>  
> -- Revamped grsecurity/PaX support. There is now only a single general-purpose distribution kernel and the configuration interface has been streamlined. Desktop users should be able to simply set
> +- Revamped grsecurity/PaX support. There is now only a single general-purpose distribution kernel and the configuration interface has been streamlined. Desktop users should be able to set

I don't think it's a good idea to change past release notes retroactively. Same for other changes below.

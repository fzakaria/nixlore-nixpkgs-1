From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-app: init at 4.2.0
Date: Mon, 23 Dec 2024 15:19:17 +0000
Message-ID: <367650.rc1895861487@nixpkgs.nixlore.dev>
In-Reply-To: <367650.patch.9ffa81f5e990@nixpkgs.nixlore.dev>
References: <367650@nixpkgs.nixlore.dev> <367650.patch.9ffa81f5e990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367650#discussion_r1895861487
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-app/info.json b/pkgs/by-name/no/notion-app/info.json
> @@ -0,0 +1,14 @@
> [...]
> +    "url": "https://desktop-release.notion-static.com/Notion-4.2.0.zip",
> +    "sha512": "FLptPNEtS9fTevSeGC00hDtpgSks+8JtEKRTtWlYPtI0vpA1KqixBdv2OaNSK1W7Krlsl25RpTOl8cJdQxcv4Q==",
> +    "releaseDate": "2024-12-11T23:55:52.967Z"
> +  },
> +  "aarch64-darwin": {
> +    "version": "4.2.0",
> +    "url": "https://desktop-release.notion-static.com/Notion-arm64-4.2.0.zip",
> +    "sha512": "cxfO3Bm7ZzAQMi0Pdwd3nvQlRPjn4w7j0ojYUCcn660YsBtoVkpNhiuqg9pbWzY0Umh+/8Zig9CGXKjjP94Iww==",

I think this is very close to a SRI hash (the kind of stuff that is passed to the hash argument in fetchers). Maybe just prefixing the hash type would work. It would make things simpler.

From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add types to template
Date: Thu, 18 Jan 2024 09:00:32 +0000
Message-ID: <281220.rc1457125716@nixpkgs.nixlore.dev>
In-Reply-To: <281220.rc1454920419@nixpkgs.nixlore.dev>
References: <281220@nixpkgs.nixlore.dev> <281220.rc1454920419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281220#discussion_r1457125716
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -188,24 +188,24 @@ In that case, please open an issue about the particular documentation convention
> [...]
>  
> -  `name`
> +  `name` (String)
>  
>    : The name of the resulting image.
>  
> -  `tag` _optional_
> +  `tag` (String, _optional_)

"Around here" we lean towards the Haskell type notation e.g. `(String | Integer)`, but we probably shouldn't use it without explanation. I've seen multiple exchanges where people discussed which notation to use and how to introduce it to readers and maintainers. From experience, I suggest not thinking too hard about it in one place, as that will just prevent any user-facing progress at all, and instead evolve it incrementally.

Which is to say: Whatever works now is fine, but we should continue refining it.

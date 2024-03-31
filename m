From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sun, 31 Mar 2024 11:30:32 +0000
Message-ID: <297654.rc1545623269@nixpkgs.nixlore.dev>
In-Reply-To: <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1545623269
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -1,66 +1,159 @@
> [...]
> +  url = "https://raw.githubusercontent.com/NixOS/nixpkgs/23.11/.version";
> +  hash = "sha256-ZHl1emidXVojm83LCVrwULpwIzKE/mYwfztVkvpruOM=";
>  }
>  ```
> -**This will reuse the old contents**.
> -Remember to invalidate the hash argument, in this case by setting the `hash` attribute to an empty string.
> +**This will produce the same output as before!**
> +To determine the new hash, set it to an empty value (it's a fake hash, hence the name of the method):

```suggestion
Set the hash to an empty string:
```

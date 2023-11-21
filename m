From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk: init at 3.0.0
Date: Tue, 21 Nov 2023 15:58:58 +0000
Message-ID: <268128.rc1400820441@nixpkgs.nixlore.dev>
In-Reply-To: <268128.patch.e9bddc495d5f@nixpkgs.nixlore.dev>
References: <268128@nixpkgs.nixlore.dev> <268128.patch.e9bddc495d5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268128#discussion_r1400820441
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdk/Gemfile.lock b/pkgs/by-name/pd/pdk/Gemfile.lock
> @@ -0,0 +1,67 @@
> [...]
> +    tty-which (0.5.0)
> +    wisper (2.0.1)
> +
> +PLATFORMS
> +  x86_64-linux
> +
> +DEPENDENCIES
> +  pdk (= 3.0.0)

```suggestion
DEPENDENCIES
  pdk
```

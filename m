From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recon-ng: init at 5.1.2
Date: Sun, 02 Mar 2025 21:20:25 +0000
Message-ID: <365416.rc1976720607@nixpkgs.nixlore.dev>
In-Reply-To: <365416.patch.e48f0a6eb584@nixpkgs.nixlore.dev>
References: <365416@nixpkgs.nixlore.dev> <365416.patch.e48f0a6eb584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365416#discussion_r1976720607
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recon-ng/setup.py b/pkgs/by-name/re/recon-ng/setup.py
> @@ -0,0 +1,25 @@
> [...]
> +    version='@version@',
> +    install_requires=[
> +        "pyyaml",
> +        "dnspython",
> +        "lxml",
> +        "mechanize",
> +        "requests",
> +        "flask"

```suggestion
        "flask",
```

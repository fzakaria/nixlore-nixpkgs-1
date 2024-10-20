From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opentrack: 2022.3.0 -> 2023.3.0
Date: Sun, 20 Oct 2024 09:06:38 +0000
Message-ID: <349971.rc1807736596@nixpkgs.nixlore.dev>
In-Reply-To: <349971.patch.77009d21ede7@nixpkgs.nixlore.dev>
References: <349971@nixpkgs.nixlore.dev> <349971.patch.77009d21ede7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349971#discussion_r1807736596
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/opentrack/default.nix b/pkgs/applications/misc/opentrack/default.nix
> @@ -36,18 +37,26 @@ in
>        owner = "opentrack";
>        repo = "opentrack";
>        rev = "opentrack-${version}";
> -      sha256 = "sha256-8gpNORTJclYUYp57Vw/0YO3XC9Idurt0a79fhqx0+mo=";
> +      sha256 = "sha256-C0jLS55DcLJh/e5yM8kLG7fhhKvBNllv5HkfCWRIfc4=";

```suggestion
      hash = "sha256-C0jLS55DcLJh/e5yM8kLG7fhhKvBNllv5HkfCWRIfc4=";
```

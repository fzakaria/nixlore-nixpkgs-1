From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versitygw: init a 1.0.8
Date: Wed, 13 Nov 2024 02:26:26 +0000
Message-ID: <355413.rc1839284092@nixpkgs.nixlore.dev>
In-Reply-To: <355413.patch.6c69ff0fec26@nixpkgs.nixlore.dev>
References: <355413@nixpkgs.nixlore.dev> <355413.patch.6c69ff0fec26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355413#discussion_r1839284092
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  ldFlags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "versity s3 gateway";

```suggestion
    description = "Versity S3 gateway, a high-performance S3 translation service";
```

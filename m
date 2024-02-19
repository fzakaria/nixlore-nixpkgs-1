From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: unstable-2024-01-29 -> unstable-2024-02-18
Date: Mon, 19 Feb 2024 11:58:37 +0000
Message-ID: <289929.rc1494441323@nixpkgs.nixlore.dev>
In-Reply-To: <289929.rc1494309829@nixpkgs.nixlore.dev>
References: <289929@nixpkgs.nixlore.dev> <289929.rc1494309829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289929#discussion_r1494441323
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/versions.json b/pkgs/servers/invidious/versions.json
> @@ -4,9 +4,9 @@
> [...]
>    },
>    "invidious": {
> -    "rev": "c005ada48723808e507d0a4d5a3363a1c14a4f07",
> -    "sha256": "sha256-KbnBdAAjScwKV4uUzyBXAQx2C7MqCdCM3gSvgNIzKAU=",
> -    "version": "unstable-2024-01-29"
> +    "rev": "e8a36985aff1a5b33ddf9abea85dd2c23422c2f7",
> +    "sha256": "sha256-3nU6z1rd1oiNmIz3Ok02xBsT4oNSGX/n+3/WbRVCbhI=",
> +    "version": "unstable-2024-02-18"

I've opened https://github.com/NixOS/nixpkgs/pull/289943 now to change the update script so the new versioning is used, update invidious and drop lsquic.

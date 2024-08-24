From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Sat, 24 Aug 2024 10:41:40 +0000
Message-ID: <336638.rc1729933781@nixpkgs.nixlore.dev>
In-Reply-To: <336638.patch.b556d675aae1@nixpkgs.nixlore.dev>
References: <336638@nixpkgs.nixlore.dev> <336638.patch.b556d675aae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336638#discussion_r1729933781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    homepage = "https://wemeet.qq.com";
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ zincentimeter ];
> +    mainProgram = "wemeetapp";
> +  };
> +

```suggestion
```

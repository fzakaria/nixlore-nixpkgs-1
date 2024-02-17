From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3proxy: init
Date: Sat, 17 Feb 2024 17:30:38 +0000
Message-ID: <267421.rc1493373671@nixpkgs.nixlore.dev>
In-Reply-To: <267421.patch.6add9650436e@nixpkgs.nixlore.dev>
References: <267421@nixpkgs.nixlore.dev> <267421.patch.6add9650436e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267421#discussion_r1493373671
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s3/s3proxy/package.nix b/pkgs/by-name/s3/s3proxy/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Access other storage backends via the S3 API";
> +    homepage = "https://github.com/gaul/s3proxy";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ camelpunch ];
> +  };

```suggestion
  meta = with lib; {
    description = "Access other storage backends via the S3 API";
    homepage = "https://github.com/gaul/s3proxy";
    changelog = "https://github.com/gaul/s3proxy/releases/tag/s3proxy-${version}";
    license = licenses.asl20;
    maintainers = with maintainers; [ camelpunch ];
  };
```

From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtsam: init at 4.2
Date: Sat, 30 Dec 2023 05:19:10 +0000
Message-ID: <277630.rc1438473724@nixpkgs.nixlore.dev>
In-Reply-To: <277630.patch.e29dbd9a5e4f@nixpkgs.nixlore.dev>
References: <277630@nixpkgs.nixlore.dev> <277630.patch.e29dbd9a5e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277630#discussion_r1438473724
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtsam/package.nix b/pkgs/by-name/gt/gtsam/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Library for sensor fusion with factor graphs and Bayes networks";
> +    homepage = "https://gtsam.org";
> +    licences = licenses.bsd3;

```suggestion
    licenses = licenses.bsd3;
```

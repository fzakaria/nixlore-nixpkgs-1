From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baidupcs-go: init at 3.9.5
Date: Thu, 31 Oct 2024 13:09:30 +0000
Message-ID: <312973.rc1824429049@nixpkgs.nixlore.dev>
In-Reply-To: <312973.patch.85ac13b7ef8e@nixpkgs.nixlore.dev>
References: <312973@nixpkgs.nixlore.dev> <312973.patch.85ac13b7ef8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312973#discussion_r1824429049
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baidupcs-go/package.nix b/pkgs/by-name/ba/baidupcs-go/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  vendorHash = "sha256-msTlXtidxLTe3xjxTOWCqx/epFT0XPdwGPantDJUGpc=";
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    maintainers = with lib.maintainers; [ xddxdd ];
> +    description = "Baidu Netdisk commandline client, mimicking Linux shell file handling commands.";
> +    homepage = "https://github.com/qjfoidnh/BaiduPCS-Go";
> +    license = licenses.asl20;

```suggestion
  meta = {
    maintainers = with lib.maintainers; [ xddxdd ];
    description = "Baidu Netdisk commandline client, mimicking Linux shell file handling commands.";
    homepage = "https://github.com/qjfoidnh/BaiduPCS-Go";
    license = lib.licenses.asl20;
```

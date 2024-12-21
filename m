From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goshs: init at 1.0.2
Date: Sat, 21 Dec 2024 18:19:23 +0000
Message-ID: <366872.rc1894667570@nixpkgs.nixlore.dev>
In-Reply-To: <366872.patch.8cfac770ffd3@nixpkgs.nixlore.dev>
References: <366872@nixpkgs.nixlore.dev> <366872.patch.8cfac770ffd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366872#discussion_r1894667570
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  vendorHash = "sha256-6UaKh2UUyGqOriAaMhiEFr20R4W/ZWxQXtXnm/BVHOc=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
Avoid `with lib;`

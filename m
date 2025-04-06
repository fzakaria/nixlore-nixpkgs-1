From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goshs: init at 1.0.2
Date: Sun, 06 Apr 2025 15:29:04 +0000
Message-ID: <396568.rc2030183603@nixpkgs.nixlore.dev>
In-Reply-To: <396568.patch.bca73ae4285b@nixpkgs.nixlore.dev>
References: <396568@nixpkgs.nixlore.dev> <396568.patch.bca73ae4285b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396568#discussion_r2030183603
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "-s"
> +    "-w"
> +  ];
> +
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "HTTP Server";

```suggestion
    description = "Simple yet feature-rich web server";
```
I feel like the description should be something more than just "HTTP Server"? I grabbed this line from their website

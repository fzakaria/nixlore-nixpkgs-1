From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlink: init at 0.0.9
Date: Thu, 03 Oct 2024 15:03:37 +0000
Message-ID: <346178.rc1786399513@nixpkgs.nixlore.dev>
In-Reply-To: <346178.patch.d042b834b1f9@nixpkgs.nixlore.dev>
References: <346178@nixpkgs.nixlore.dev> <346178.patch.d042b834b1f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346178#discussion_r1786399513
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlink/package.nix b/pkgs/by-name/wl/wlink/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    udev
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      package = wlink;
> +      version = "${version}";

This is the default AFAIK

```suggestion
```

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Tue, 08 Oct 2024 20:38:43 +0000
Message-ID: <346463.rc1792475550@nixpkgs.nixlore.dev>
In-Reply-To: <346463.patch.2089b0d9617d@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.patch.2089b0d9617d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1792475550
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    homepage = "https://styluslabs.com/";
> +    description = "Cross-platform (Windows, Mac, Linux, iOS, Android) application for handwritten notes.";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ lukts30 ];

I'm familiar enough with the drv by now and know the program well enough to review.

If you'd like, feel free to add me to the maintainers :) 

```suggestion
    maintainers = with lib.maintainers; [ lukts30 atemu ];
```

From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inotify-info: init at unstable-2024-01-05
Date: Mon, 05 Feb 2024 22:01:39 +0000
Message-ID: <286538.rc1478955980@nixpkgs.nixlore.dev>
In-Reply-To: <286538.patch.248d90e6ec20@nixpkgs.nixlore.dev>
References: <286538@nixpkgs.nixlore.dev> <286538.patch.248d90e6ec20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286538#discussion_r1478955980
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inotify-info/package.nix b/pkgs/by-name/in/inotify-info/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Easily track down the number of inotify watches, instances, and which files are being watched.";
> +    homepage = "https://github.com/mikesart/inotify-info";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.motiejus ];

```suggestion
    maintainers = with maintainers; [ motiejus ];
```

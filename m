From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beyond-all-reason: init at 1.2988.0
Date: Tue, 22 Apr 2025 22:05:37 +0000
Message-ID: <398686.rc2054954048@nixpkgs.nixlore.dev>
In-Reply-To: <398686.patch.1fab1498a5a4@nixpkgs.nixlore.dev>
References: <398686@nixpkgs.nixlore.dev> <398686.patch.1fab1498a5a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398686#discussion_r2054954048
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beyond-all-reason/package.nix b/pkgs/by-name/be/beyond-all-reason/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://www.beyondallreason.info/";
> +    downloadPage = "https://www.beyondallreason.info/download";
> +    changelog = "https://github.com/beyond-all-reason/BYAR-Chobby/releases/tag/v${version}";
> +    description = "Free Real Time Strategy Game with a grand scale and full physical simulation in a sci-fi setting";
> +    license = lib.licenses.gpl2Plus;
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = [ "x86_64-linux" ];
```

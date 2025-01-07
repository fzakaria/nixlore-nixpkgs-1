From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inori: init at 0.2.2
Date: Tue, 07 Jan 2025 12:56:20 +0000
Message-ID: <371762.rc1905417929@nixpkgs.nixlore.dev>
In-Reply-To: <371762.patch.4882bd152bbc@nixpkgs.nixlore.dev>
References: <371762@nixpkgs.nixlore.dev> <371762.patch.4882bd152bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371762#discussion_r1905417929
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inori/package.nix b/pkgs/by-name/in/inori/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Client for the Music Player Daemon (MPD)";
> +    homepage = "https://github.com/eshrh/inori";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.unix;
```

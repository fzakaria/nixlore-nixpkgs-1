From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inori: init at 0.2.2
Date: Tue, 07 Jan 2025 12:19:10 +0000
Message-ID: <371762.rc1905373486@nixpkgs.nixlore.dev>
In-Reply-To: <371762.rc1905355846@nixpkgs.nixlore.dev>
References: <371762@nixpkgs.nixlore.dev> <371762.rc1905355846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371762#discussion_r1905373486
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inori/package.nix b/pkgs/by-name/in/inori/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-mmzJXIl0wfcyEaYc2wZfA22ZEbTQXG5LVqxEQ4+x76M=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "inori client for the Music Player Daemon (MPD)";

Using the first line of the upstream's [README.md](https://github.com/eshrh/inori/blob/436873da2df9245679529fb1da8748964fb94186/README.md?plain=1#L22) for the description.

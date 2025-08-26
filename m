From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpdris2-rs: init at 1.0.2
Date: Tue, 26 Aug 2025 17:57:25 +0000
Message-ID: <425185.rc2301725271@nixpkgs.nixlore.dev>
In-Reply-To: <425185.patch.9ab4929950d0@nixpkgs.nixlore.dev>
References: <425185@nixpkgs.nixlore.dev> <425185.patch.9ab4929950d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425185#discussion_r2301725271
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpdris2-rs/package.nix b/pkgs/by-name/mp/mpdris2-rs/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    description = "Exposing MPRIS V2.2 D-Bus interface for MPD";
> +    longDescription = ''
> +      A lightweight implementation of MPD to D-Bus bridge, which exposes MPD
> +      player and playlist information onto MPRIS2 interface so other programs
> +      can use this generic interface to retrieve MPD's playback state.
> +    '';
> +    homepage = "https://github.com/szclsya/mpdris2-rs";
> +    changelog = "https://github.com/szclsya/mpdris2-rs/blob/${finalAttrs.src.rev}/Changes.md";

```suggestion
    changelog = "https://github.com/szclsya/mpdris2-rs/blob/${finalAttrs.src.tag}/Changes.md";
```

Or just ignore this

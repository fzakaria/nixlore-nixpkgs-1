From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inori: init at 0.2.2
Date: Tue, 07 Jan 2025 12:02:27 +0000
Message-ID: <371762.rc1905355846@nixpkgs.nixlore.dev>
In-Reply-To: <371762.patch.4882bd152bbc@nixpkgs.nixlore.dev>
References: <371762@nixpkgs.nixlore.dev> <371762.patch.4882bd152bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371762#discussion_r1905355846
X-GitHub-Login: donovanglover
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

```suggestion
    description = "Music Player Daemon (MPD) client built with Rust";
```

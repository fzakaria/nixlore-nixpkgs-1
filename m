From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brave: add arm64 support
Date: Sat, 30 Mar 2024 14:59:18 +0000
Message-ID: <298042.rc1545421279@nixpkgs.nixlore.dev>
In-Reply-To: <298042.patch.321f34088522@nixpkgs.nixlore.dev>
References: <298042@nixpkgs.nixlore.dev> <298042.patch.321f34088522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298042#discussion_r1545421279
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -1,214 +1,17 @@
> [...]
> +      then callPackage /make-brave.nix { } {
> +      pname = "brave";
> +      version = "1.64.113";
> +      url = "https://github.com/brave/brave-browser/releases/download/v1.64.113/brave-browser_1.64.113_amd64.deb";
> +      hash = "sha256-T0uVq1yxDXNi6x9ot5bs3NRaOQ+RwBThvULS6EZ+Bdg=";
> +      platform = "x86_64-linux";
> +    } else throw "Unsupported platform.";
> +}

The last line should be blank.
```suggestion
}

```

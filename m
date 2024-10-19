From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sat, 19 Oct 2024 22:26:57 +0000
Message-ID: <347222.c2424247590@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2424247590
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope it fails:
```console
error: builder for '/nix/store/9n5fhrxlv2i87pdv484w9shk2fqmqza0-zen-browser-unwrapped-1.0.1-a.11.drv' failed to produce output path for output 'out' at '/nix/store/9n5fhrxlv2i87pdv484w9shk2fqmqza0-zen-browser-unwrapped-1.0.1-a.11.drv.chroot/root/nix/store/zn6s8r0ydhsdlhxp6n5j4xmbnwn1rn4v-zen-browser-unwrapped-1.0.1-a.11'
error: 1 dependencies of derivation '/nix/store/664z5ag6zl5646zqs1402sqir517fy8a-zen-browser-1.0.1-a.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iwnym4g4i0hnn8iq0mhh4vy8kk4w8b26-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xr5fxivf1ngfnvla1z9ylfhbzf6fi8vs-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rlwn1lbpgw36c1q4d48lbglcwf2izkza-zen-browser-1.0.1-a.11-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kf0fw3yi39mnfg11pcikjngm7xnr5cgk-home-manager-generation.drv' failed to build
```

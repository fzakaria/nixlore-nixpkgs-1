From: "VincentSaelzler" <VincentSaelzler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ollama: AMD GPU Not Detected Until Manual Service Restart
Date: Fri, 27 Jun 2025 02:23:20 +0000
Message-ID: <419097.c3011144380@nixpkgs.nixlore.dev>
In-Reply-To: <419097@nixpkgs.nixlore.dev>
References: <419097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419097#issuecomment-3011144380
X-GitHub-Login: VincentSaelzler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Update:_ Apologies, the system was on the stable branch before. I switched the system as a whole to the unstable branch. Before, Ollama was the stable version, now it is the unstable version.

There is no change in the behavior of the system. The bug still persists.

```sh
# updated (unstable) system metadata
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11pre820854.30a61f056ac4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/v4lw1xzkzyqisqkvliki65hg0rv76kri-nixos/nixos`
```

```sh
# ollama version info
readlink -f $(which ollama)
/nix/store/kah28w67i994r15qiz7v3qfyprjg8wx0-ollama-0.9.1/bin/ollama

ollama --version
ollama version is 0.9.1
```

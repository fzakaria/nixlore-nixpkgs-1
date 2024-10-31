From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: rename source directory to avoid rebuilds
Date: Thu, 31 Oct 2024 00:46:26 +0000
Message-ID: <352509.c2448762001@nixpkgs.nixlore.dev>
In-Reply-To: <352509@nixpkgs.nixlore.dev>
References: <352509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352509#issuecomment-2448762001
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
emily@yuyuko ~/D/nixpkgs ((f2ec8728))> nix eval '.?rev=6968567d601da88ff67834173c9384f7a7be3d3d'#auto-patchelf
warning: could not read HEAD ref from repo at '/Users/emily/Developer/nixpkgs', using 'master'
«derivation /nix/store/w8vys26wnqbnpm1xc6qlyn9v5p4smib1-auto-patchelf-0-unstable-2024-08-14.drv»
emily@yuyuko ~/D/nixpkgs ((f2ec8728))> nix eval -f . auto-patchelf
«derivation /nix/store/w8vys26wnqbnpm1xc6qlyn9v5p4smib1-auto-patchelf-0-unstable-2024-08-14.drv»
```

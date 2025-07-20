From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Sun, 20 Jul 2025 10:32:16 +0000
Message-ID: <412324.c3094428753@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3094428753
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still broken, and the alternative of using "--additional-flags "gpus --all"" doesn't seem to work with any graphical application, although it does allow **only** nvidia-smi to work for some reason @ereslibre 

edit: I am using nixos-unstable-small, where PR #421088 is included

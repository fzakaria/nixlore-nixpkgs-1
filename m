From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: VLC segfaults in wayland when loading mkv or webm
Date: Sat, 22 Mar 2025 13:51:39 +0000
Message-ID: <320467.c2745276592@nixpkgs.nixlore.dev>
In-Reply-To: <320467@nixpkgs.nixlore.dev>
References: <320467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320467#issuecomment-2745276592
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We reportedly have issues with VLC's VDPAU support (https://github.com/NixOS/nixpkgs/issues/299174) including some segmentation faults, and due to not being able to figure out the cause properly I have disabled it for now in https://github.com/NixOS/nixpkgs/pull/392101. Can you check whether your crash still occurs without VDPAU support?

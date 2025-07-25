From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Fri, 25 Jul 2025 21:41:02 +0000
Message-ID: <412324.c3120452605@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3120452605
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Anseryde thanks for following up and sorry for not being able to give you a direct answer.

All I can tell you right now is that I am using `distrobox` from main (https://github.com/89luca89/distrobox) and it's working for me in the version I was at (commit 71cf8295fb74bb2805904cb3fb497556331ec169).

However, with the distrobox that we have in NixOS (1.8.1.2) I can reproduce your issue.

I have to check out what is the difference with our version in NixOS and how we can fix that.

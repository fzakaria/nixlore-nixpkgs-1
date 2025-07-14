From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice{-cn}: Change to licenses.unfree due to potential copyright infrigement issues
Date: Mon, 14 Jul 2025 12:35:02 +0000
Message-ID: <425038.c3069326754@nixpkgs.nixlore.dev>
In-Reply-To: <425038@nixpkgs.nixlore.dev>
References: <425038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425038#issuecomment-3069326754
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree.  The EULA states
```
(1) Except as otherwise expressly permitted in writing by WPS Office, you may not: (a) duplicate (except in the course of downloading or installing) or modify the Software, or (b) transfer, resell, re-license, sub-license, lease, lend, rent or otherwise distribute the Software or any part thereof to any third party.
```
The derivation runs patchelf on the upstream binaries, which counts as modifying (compare with what is mentioned for NVIDIA X11 under https://nixos.org/manual/nixpkgs/stable/#sec-meta-license).

Maybe this should also get an announcement as there will be posts on discourse, GH Issues,... asking why this no longer comes from the binary cache.

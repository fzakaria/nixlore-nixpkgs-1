From: "Moonlight63" <Moonlight63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.14
Date: Sat, 03 May 2025 04:48:13 +0000
Message-ID: <396716.c2848429780@nixpkgs.nixlore.dev>
In-Reply-To: <396716@nixpkgs.nixlore.dev>
References: <396716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396716#issuecomment-2848429780
X-GitHub-Login: Moonlight63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also just happened to me. Stable 24.11 nixpkgs, stable nvidia driver, zen kernel. Reverting my flake.lock for now.

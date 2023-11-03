From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: talosctl go vendor FOD fails to assemble with go 1.20, worked with 1.19
Date: Fri, 03 Nov 2023 10:03:48 +0000
Message-ID: <264127.c1792158967@nixpkgs.nixlore.dev>
In-Reply-To: <264127@nixpkgs.nixlore.dev>
References: <264127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264127#issuecomment-1792158967
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do a bisect on `nix-build -A talosctl` with a real nixpkgs checkout.

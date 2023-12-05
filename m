From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox no WebGL and no audio (both firefox-esr and firefox)
Date: Tue, 05 Dec 2023 15:49:19 +0000
Message-ID: <272269.c1841064109@nixpkgs.nixlore.dev>
In-Reply-To: <272269@nixpkgs.nixlore.dev>
References: <272269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272269#issuecomment-1841064109
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Graphics acceleration for Nix built applications requires extra setup on both non-NixOS and WSL. You're using both, so you need twice as much extra setup, and I don't think this kind of thing is documented anywhere.

Source: am NixOS-WSL maintainer.

From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: fails to register boot loader on nixos-unstable
Date: Sun, 25 May 2025 12:59:14 +0000
Message-ID: <410673.c2907812518@nixpkgs.nixlore.dev>
In-Reply-To: <410673@nixpkgs.nixlore.dev>
References: <410673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410673#issuecomment-2907812518
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the issue I get sent to the grub rescue shell, and the pr by @joshprk does fix it.

let me know how I can find the logs in the meanwhile maybe I can git bisect.

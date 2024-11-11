From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot sign in to proton-pass application
Date: Mon, 11 Nov 2024 20:47:28 +0000
Message-ID: <355095.c2468995096@nixpkgs.nixlore.dev>
In-Reply-To: <355095@nixpkgs.nixlore.dev>
References: <355095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355095#issuecomment-2468995096
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to test the fix you can `nix run github:massix/nixpkgs/fix/proton-pass-login#proton-pass`, you should have both the tray icon working *and* the ability to log in.

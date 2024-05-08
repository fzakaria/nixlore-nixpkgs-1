From: "RemcoSchrijver" <RemcoSchrijver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter can't detect built-in Android Studio JDK (JBR) and connected device
Date: Wed, 08 May 2024 08:04:10 +0000
Message-ID: <309467.c2099988224@nixpkgs.nixlore.dev>
In-Reply-To: <309467@nixpkgs.nixlore.dev>
References: <309467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309467#issuecomment-2099988224
X-GitHub-Login: RemcoSchrijver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use [nix-direnv](https://github.com/nix-community/nix-direnv) for activating my dev environments, and I use a flake to load flutter etc.

However looking more closely at your problem, did you ever start up android-studio, and did you initialize your jdk? Because it seems that android studio just did not load this yet.

From: "wexder" <wexder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Flutter Flake
Date: Sun, 07 Jan 2024 16:45:54 +0000
Message-ID: <267263.c1880109541@nixpkgs.nixlore.dev>
In-Reply-To: <267263@nixpkgs.nixlore.dev>
References: <267263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267263#issuecomment-1880109541
X-GitHub-Login: wexder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone struggling to make https://github.com/contrun/nix-flutter-project-template work, make sure you don't have any config set in flutter. Clear it with `flutter config --android-sdk=` and `flutter config --android-studio-dir=`

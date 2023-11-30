From: "dudozermaks" <dudozermaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Flutter Flake
Date: Thu, 30 Nov 2023 13:21:32 +0000
Message-ID: <267263.c1833776336@nixpkgs.nixlore.dev>
In-Reply-To: <267263@nixpkgs.nixlore.dev>
References: <267263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267263#issuecomment-1833776336
X-GitHub-Login: dudozermaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hatch01 I could not reproduce your error.
Steps:
`gh repo clone https://github.com/hatch01/nix-flutter-tests`
`nix develop`
`flutter build apk`
try to do them yourself, maybe this will help. but I have no clue why this is happening.

The trouble here is, that for some reason you have no android-33 in your android-sdk folder. Flutter needs it in order to build apk. But in `flake.nix` specified exactly that version of android platforms...

From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove Gradle 7 due to deprecation
Date: Sat, 16 Aug 2025 17:44:55 +0000
Message-ID: <358845.c3193814478@nixpkgs.nixlore.dev>
In-Reply-To: <358845@nixpkgs.nixlore.dev>
References: <358845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358845#issuecomment-3193814478
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see `openjfx` in the list, but it looks like versions prior to 23 require `gradle_7`:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/openjfx/package.nix#L60

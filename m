From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zed-editor
Date: Sat, 05 Jul 2025 10:24:46 +0000
Message-ID: <422673.c3038708589@nixpkgs.nixlore.dev>
In-Reply-To: <422673@nixpkgs.nixlore.dev>
References: <422673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422673#issuecomment-3038708589
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please put it behind `lib.optionals stdenv.hostPlatform.isDarwin` for now, until we get confirmation it also fails on Linux (which does not appear to be the case)

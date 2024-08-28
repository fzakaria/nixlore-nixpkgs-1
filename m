From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple imports of the same NixOS module not allowed with flake
Date: Wed, 28 Aug 2024 06:14:28 +0000
Message-ID: <340361.c2336415607@nixpkgs.nixlore.dev>
In-Reply-To: <340361@nixpkgs.nixlore.dev>
References: <340361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340361#issuecomment-2336415607
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is quite annoying when you have several modules with the same module dependency, and have situations where you want to import two or more of them.

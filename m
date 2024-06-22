From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `flutter323` does not actually provide the beta version
Date: Sat, 22 Jun 2024 17:27:58 +0000
Message-ID: <321798.c2184116922@nixpkgs.nixlore.dev>
In-Reply-To: <321798@nixpkgs.nixlore.dev>
References: <321798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321798#issuecomment-2184116922
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you can use `nix repl` to try and evaluate what's going on. Check the unwrapped attribute in Flutter and see what the `buildPhase` has in it.

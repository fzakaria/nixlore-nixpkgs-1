From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Flutter Flake
Date: Thu, 30 Nov 2023 18:18:12 +0000
Message-ID: <267263.c1834312393@nixpkgs.nixlore.dev>
In-Reply-To: <267263@nixpkgs.nixlore.dev>
References: <267263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267263#issuecomment-1834312393
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution was to ensure that nothing was in the environment (vscode in my case), and then run `nix-collect-garbage -d` to cleanup everything.

From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `flutterPackages-source.stable`
Date: Mon, 18 Nov 2024 21:55:35 +0000
Message-ID: <357088.c2484212809@nixpkgs.nixlore.dev>
In-Reply-To: <357088@nixpkgs.nixlore.dev>
References: <357088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357088#issuecomment-2484212809
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been aware, the problem is the update script got broken when changing `*Platform` -> `stdenv.*Platform`. I haven't had the energy to revert that change and rerun the script.

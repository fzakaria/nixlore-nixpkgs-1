From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/users-groups: eval breaks with xonsh on RISC-V
Date: Sat, 10 May 2025 02:26:39 +0000
Message-ID: <405757.c2868236200@nixpkgs.nixlore.dev>
In-Reply-To: <405757@nixpkgs.nixlore.dev>
References: <405757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405757#issuecomment-2868236200
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt bisected it to https://github.com/NixOS/nixpkgs/commit/be4d27febe7776aac010f1ce11e1ff1f60f09bdd being the culprit.

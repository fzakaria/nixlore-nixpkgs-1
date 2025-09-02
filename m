From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: prismlauncher-offline
Date: Tue, 02 Sep 2025 13:31:48 +0000
Message-ID: <377969.c3245367705@nixpkgs.nixlore.dev>
In-Reply-To: <377969@nixpkgs.nixlore.dev>
References: <377969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377969#issuecomment-3245367705
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
pkgs.prismlauncher-unwrapped.overrideAttrs = {
  src = pkgs.fetchFromGitHub {
     owner = "diegiwg";
     repo = "prismlauncher-cracked";
     hash = lib.fakeHash; #TODO: Add Correct Hash Here.
  };
}

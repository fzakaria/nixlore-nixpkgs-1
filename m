From: "DanielSiepmann" <DanielSiepmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent update causes VLC to segfault
Date: Tue, 25 Jun 2024 20:21:18 +0000
Message-ID: <283083.c2189899141@nixpkgs.nixlore.dev>
In-Reply-To: <283083@nixpkgs.nixlore.dev>
References: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083#issuecomment-2189899141
X-GitHub-Login: DanielSiepmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is added via nixos-hardware for all intel based gpus: https://github.com/NixOS/nixos-hardware/blob/master/common/gpu/intel/default.nix

I've no experience in those areas and am unfamiliar with alternatives.
But one can probably change the VLC setting by hand:
![image](https://github.com/NixOS/nixpkgs/assets/354250/e2dc2c12-0f56-4be4-b9e9-94eb2c85deb5)

Not sure what would be a proper solution. Maybe there is an alternative implementation available that should be used instead within nixos-hardware?

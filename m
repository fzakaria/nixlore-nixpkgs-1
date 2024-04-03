From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-scripts: init at ${linuxHeaders.version}
Date: Wed, 03 Apr 2024 15:02:56 +0000
Message-ID: <301260.c2034867354@nixpkgs.nixlore.dev>
In-Reply-To: <301260@nixpkgs.nixlore.dev>
References: <301260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301260#issuecomment-2034867354
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure about packaging individual kernel scripts. Isn't a Nix shell enough? Would this be used anywhere in Nixpkgs?

I agree to a certain degree, nevertheless this script is special as it is "standalone enough", IMHO. 

I'm in OS dev space, regularly compile Linux kernels, and sometimes I need the ELF (vmlinux) instead of the compressed image. (Not in a Nix shell but in a derivation).

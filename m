From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.27.2 -> 1.27.4
Date: Wed, 13 Mar 2024 05:33:45 +0000
Message-ID: <293427.c1993601077@nixpkgs.nixlore.dev>
In-Reply-To: <293427@nixpkgs.nixlore.dev>
References: <293427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293427#issuecomment-1993601077
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It reports 
> error: a 'x86_64-linux' with features {} is required to build '/nix/store/g3w73yc0j2xij8wfr1lwvwddrcv8dx4h-append-initrd-secrets.drv', but I am a 'x86_64-darwin' with features {benchmark, big-parallel, nixos-test}

I have no idea why this is requiring `append-initrd-secrets.drv` on `darwin`. Is there anything wrong in this package? Or in somewhere else?

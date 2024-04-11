From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] protonvpn-gui: 4.1.10 -> 4.3.0
Date: Thu, 11 Apr 2024 23:06:25 +0000
Message-ID: <302011.c2050694608@nixpkgs.nixlore.dev>
In-Reply-To: <302011@nixpkgs.nixlore.dev>
References: <302011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302011#issuecomment-2050694608
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WolfangAukang seems latest nixos-stable (23.11) cannot run `protonvpn-app` as it crashes with `ModuleNotFoundError: No module named 'bcrypt._bcrypt'`. 

I'm not a Python developer, but I've noticed that Python versions vary between packages: `protonvpn-gui` uses Python 3.11, while others are built using Python 3.12

Details: https://gist.github.com/raspher/11a684f4979269ed306595d563ef7096

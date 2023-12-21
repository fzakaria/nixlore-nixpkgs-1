From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Thu, 21 Dec 2023 17:57:13 +0000
Message-ID: <272997.r1793438557@nixpkgs.nixlore.dev>
In-Reply-To: <272997@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#pullrequestreview-1793438557
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 272997` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- python310Packages.dnf4
- python310Packages.dnf4.man
- python310Packages.dnf4.py
- python311Packages.dnf4
- python311Packages.dnf4.man
- python311Packages.dnf4.py

Weird, I had to build `python3Packages.dnf-plugins-core` and `dnf4` manually. Did ofborg do a booboo?

Looks mostly good to me, just a nit.

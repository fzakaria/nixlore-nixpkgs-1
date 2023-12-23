From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Sat, 23 Dec 2023 14:01:33 +0000
Message-ID: <272997.c1868300422@nixpkgs.nixlore.dev>
In-Reply-To: <272997@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#issuecomment-1868300422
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

LGTM, but the ofborg eval is still weird...

@ofborg build python310Packages.dnf4 python310Packages.dnf4.passthru.tests python311Packages.dnf4 python311Packages.dnf4.passthru.tests python310Packages.dnf-plugins-core python310Packages.dnf-plugins-core.passthru.tests python311Packages.dnf-plugins-core python311Packages.dnf-plugins-core.passthru.tests dnf4 dnf4.passthru.tests

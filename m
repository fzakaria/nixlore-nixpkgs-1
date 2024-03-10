From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnf4: 4.18.2 -> 4.19.0
Date: Sun, 10 Mar 2024 13:40:58 +0000
Message-ID: <287262.c1987235649@nixpkgs.nixlore.dev>
In-Reply-To: <287262@nixpkgs.nixlore.dev>
References: <287262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287262#issuecomment-1987235649
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the problem with the python312Packages was resolved on master:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built:

- dnf-plugins-core (python311Packages.dnf-plugins-core)
- dnf-plugins-core.man (python311Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- python311Packages.dnf4
- python311Packages.dnf4.man
- python311Packages.dnf4.py
- python312Packages.dnf4
- python312Packages.dnf4.man
- python312Packages.dnf4.py

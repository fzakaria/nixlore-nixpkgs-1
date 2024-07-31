From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgsrip: init at 0.1.11
Date: Wed, 31 Jul 2024 13:38:07 +0000
Message-ID: <316209.c2260549289@nixpkgs.nixlore.dev>
In-Reply-To: <316209@nixpkgs.nixlore.dev>
References: <316209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316209#issuecomment-2260549289
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved `pgsrip` to be an application since we don't really need its module.

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- cleanit (python312Packages.cleanit)
- cleanit.dist (python312Packages.cleanit.dist)
- pgsrip
- pgsrip.dist
- python311Packages.cleanit
- python311Packages.cleanit.dist
- python311Packages.trakit
- python311Packages.trakit.dist
- python312Packages.trakit
- python312Packages.trakit.dist

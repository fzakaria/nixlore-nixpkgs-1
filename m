From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seabird: init at 0.2.2
Date: Sat, 09 Mar 2024 15:24:05 +0000
Message-ID: <292581.c1986884923@nixpkgs.nixlore.dev>
In-Reply-To: <292581@nixpkgs.nixlore.dev>
References: <292581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292581#issuecomment-1986884923
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaced (invalid) `install` phase by `postInstall` hook. Also fixed invalid icon filename.

---

Result of `nixpkgs-review pr 292581` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- seabird

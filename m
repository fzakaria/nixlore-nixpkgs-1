From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcad: 3.32.1.0 -> 3.32.3.1
Date: Fri, 27 Jun 2025 15:28:22 +0000
Message-ID: <417416.c3013461461@nixpkgs.nixlore.dev>
In-Reply-To: <417416@nixpkgs.nixlore.dev>
References: <417416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417416#issuecomment-3013461461
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yvesf please consider moving `qcad` to `pkgs/by-name`, so that you can merge those updates yourself in the future. There are plenty of examples in `pkgs/by-name` using `libsForQt5`.

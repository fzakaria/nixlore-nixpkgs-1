From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyrefly: init at 0.17.1
Date: Sun, 01 Jun 2025 21:59:21 +0000
Message-ID: <412863.c2927962051@nixpkgs.nixlore.dev>
In-Reply-To: <412863@nixpkgs.nixlore.dev>
References: <412863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412863#issuecomment-2927962051
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, then leave it in `by-name` and instead use `buildPythonApplication` and not `buildPythonPackage` like the snippet you have

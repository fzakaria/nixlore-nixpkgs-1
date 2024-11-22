From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Fri, 22 Nov 2024 14:46:45 +0000
Message-ID: <357946.c2493927575@nixpkgs.nixlore.dev>
In-Reply-To: <357946@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#issuecomment-2493927575
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit that adds the maintainer should come before the one that adds the package, which ensures that commits can be compiled in order (helps bisecting)

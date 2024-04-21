From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lc0: init at 0.30.0
Date: Sun, 21 Apr 2024 17:10:49 +0000
Message-ID: <305525.c2068137581@nixpkgs.nixlore.dev>
In-Reply-To: <305525@nixpkgs.nixlore.dev>
References: <305525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305525#issuecomment-2068137581
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite disabling accelerate via meson flags, it still seems to look for it on darwin, per the CI, hence the darwin build failures

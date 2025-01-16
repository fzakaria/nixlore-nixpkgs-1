From: "igo95862" <igo95862@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Thu, 16 Jan 2025 15:28:43 +0000
Message-ID: <373790.c2596031336@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-2596031336
X-GitHub-Login: igo95862
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it didn't add `/nix/store/nry0s0qsm474x15kzhggmck1p6fhj7lp-bubblejail-0.9.4.1/lib/python3.12/site-packages` bubblejail to `sys.path`. Not familiar how NixOS handles the `sys.path` but this is clearly the source of the issues.

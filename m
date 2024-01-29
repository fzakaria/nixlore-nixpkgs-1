From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Mon, 29 Jan 2024 19:55:57 +0000
Message-ID: <283860.c1915455028@nixpkgs.nixlore.dev>
In-Reply-To: <283860@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#issuecomment-1915455028
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a Nix string literal with a shell script that calls a shell script? function? to generate another shell script. It's a miracle that it's not even crazier.

Yes, I'm a bit unhappy at the situation due to the crazy quoting required, unfortunately I fear that it might be too late to change the implementation to make it more sane.

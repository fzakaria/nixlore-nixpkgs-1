From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook-xsltng: init at 2.5.0
Date: Sat, 16 Nov 2024 11:55:33 +0000
Message-ID: <352804.c2480535919@nixpkgs.nixlore.dev>
In-Reply-To: <352804@nixpkgs.nixlore.dev>
References: <352804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352804#issuecomment-2480535919
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've figured out that the problem is related to the shebang on the top of `xspec.sh`, and have fixed it (among others) up. Now the package recipe is well functional.

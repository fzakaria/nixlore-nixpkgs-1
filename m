From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sysupdate: allow lists in sysupdate config
Date: Fri, 02 Feb 2024 17:43:57 +0000
Message-ID: <285315.c1924393612@nixpkgs.nixlore.dev>
In-Reply-To: <285315@nixpkgs.nixlore.dev>
References: <285315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285315#issuecomment-1924393612
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I did as well, I only thought to change it since the parent directories were not created by sysupdate, thus causing breakages.

Though it's not a demonstration of actual usage, the option's example does have a UKI in it.

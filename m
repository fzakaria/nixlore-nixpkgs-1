From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.beancount: 2.3.6 -> 3.0.0
Date: Wed, 19 Jun 2024 13:11:17 +0000
Message-ID: <320696.c2178688509@nixpkgs.nixlore.dev>
In-Reply-To: <320696@nixpkgs.nixlore.dev>
References: <320696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320696#issuecomment-2178688509
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the additional tools, such as `bean-price` and `bean-query`, have been removed from the main Beancount project and relocated to their own subprojects. Therefore, we might want to package them for nixpkgs as well. It also appears that `fava` is currently incompatible with the new v3 version.

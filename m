From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin: 9.3 -> 9.4
Date: Fri, 20 Jun 2025 10:07:38 +0000
Message-ID: <414137.c2990693247@nixpkgs.nixlore.dev>
In-Reply-To: <414137@nixpkgs.nixlore.dev>
References: <414137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414137#issuecomment-2990693247
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, could you please rebase this on master/nixos-unstable and pin the python dependency to `python312`? pgadmin depends on pony which does not support Python 3.13, which is the default on unstable as of today

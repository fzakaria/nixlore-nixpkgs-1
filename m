From: "brechtcs" <brechtcs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lighttpd: add reload support
Date: Thu, 19 Oct 2023 08:25:28 +0000
Message-ID: <261792.r1687033594@nixpkgs.nixlore.dev>
In-Reply-To: <261792@nixpkgs.nixlore.dev>
References: <261792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261792#pullrequestreview-1687033594
X-GitHub-Login: brechtcs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

For future reference the `SIGUSR1` signal used by lighttpd is documented [here](https://git.lighttpd.net/lighttpd/lighttpd1.4/src/branch/master/doc/initscripts.txt).

Reviewed-by: brechtcs <brechtcs@users.noreply.github.com>

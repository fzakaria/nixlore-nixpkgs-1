From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: change bantime default to not be config breaking
Date: Sat, 21 Oct 2023 00:54:24 +0000
Message-ID: <262423.r1691034386@nixpkgs.nixlore.dev>
In-Reply-To: <262423@nixpkgs.nixlore.dev>
References: <262423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262423#pullrequestreview-1691034386
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Default is 10 min
https://github.com/search?q=repo%3Afail2ban%2Ffail2ban+%2Fbantime.%2B600%2F&type=code

https://github.com/fail2ban/fail2ban/blob/eed319e896f603471cc4027b353b8535faac4208/config/jail.conf#L103

Reviewed-by: Artturin <Artturin@users.noreply.github.com>

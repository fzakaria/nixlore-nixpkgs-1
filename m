From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Sat, 08 Mar 2025 10:13:04 +0000
Message-ID: <387642.r2669093865@nixpkgs.nixlore.dev>
In-Reply-To: <387642@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#pullrequestreview-2669093865
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested again, again after after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/10069ef4cf863633f57238f179a0297de84bd8d3):

*   With proper configuration file, `dovecot` starts and handles POP3- and IMAP-connections, without the need to create `/etc/dovecot`.
*   The test derivations `dovecot.tests nixosTests.{alps,dovecot,gitlab,opensmtpd,opensmtpd-rspamd,parsedmarc,rss2email}` build/pass successfully.

Thanks for the update.  LGTM!

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>

From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: 1.22.1 -> 1.23.2
Date: Sun, 23 Feb 2025 00:59:52 +0000
Message-ID: <384340.c2676480734@nixpkgs.nixlore.dev>
In-Reply-To: <384340@nixpkgs.nixlore.dev>
References: <384340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384340#issuecomment-2676480734
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> Building subPackage ./internal/spamassassin/spamc
       > Building subPackage ./internal/stats
       > Building subPackage ./internal/storage
       > Building subPackage ./internal/tools
       > Building subPackage ./internal/updater
       > Building subPackage ./sendmail
       > Building subPackage ./sendmail/cmd
       > Building subPackage ./server
       > Building subPackage ./server/apiv1
       > Building subPackage ./server/handlers
       > Building subPackage ./server/webhook
       > Building subPackage ./server/websockets
       > Running phase: checkPhase
       > ok   github.com/axllent/mailpit/internal/html2text   0.178s
       > panic: open /etc/protocols: operation not permitted
       >
       > goroutine 1 [running]:
       > modernc.org/libc/honnef.co/go/netdb.init.0()
       >     /private/tmp/nix-build-mailpit-1.22.3.drv-0/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x640
       > FAIL github.com/axllent/mailpit/internal/linkcheck   0.264s
       > FAIL
```

From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 00:43:18 +0000
Message-ID: <305538.rc1597527945@nixpkgs.nixlore.dev>
In-Reply-To: <305538.r2051272158@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.r2051272158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597527945
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/cyrus-cli b/pkgs/by-name/cy/cyrus-imapd/cyrus-cli
> @@ -0,0 +1,80 @@
> [...]
> +   expire        expire messages and duplicate delivery database entries
> +   arbitron      arbitron mailboxes
> +   cvt_cyrusdb   convert a database file between cyrus database formats
> +   arbitronsort  sorts arbitron(8) output
> +   ipurge        delete mail from IMAP mailbox or partition based on age or size
> +   makedirs      Sets up the Cyrus IMAPd system directories (spools)
> +
> +EOF

```suggestion
   arbitronsort  sort arbitron(8) output
   ipurge        delete mail from IMAP mailbox or partition based on age or size
   makedirs      set up the Cyrus IMAPd system directories (spools)
EOF
```

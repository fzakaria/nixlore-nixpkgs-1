From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 03:35:48 +0000
Message-ID: <305538.rc1597543712@nixpkgs.nixlore.dev>
In-Reply-To: <305538.rc1597539366@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.rc1597539366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597543712
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix

I'm a bit confused here, what configuration file do the options `proto`, `prefork`, `listen` etc go in? If the names of these options are controlled by upstream we can put them in a generic attribute set specified by the user. Then you'd only need to define one option rather than all the sub-options that the Cyrus documentation covers.

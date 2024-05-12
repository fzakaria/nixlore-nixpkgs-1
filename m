From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 04:00:36 +0000
Message-ID: <305538.rc1597545805@nixpkgs.nixlore.dev>
In-Reply-To: <305538.rc1597539366@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.rc1597539366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597545805
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix

> Or you mean delete the specific options and let the end user to set it?

Yes that's exactly what I mean. Remove the individual options and provide one attribute set that allows setting all options in that category.

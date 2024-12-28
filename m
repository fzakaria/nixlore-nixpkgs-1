From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetIDNEncode: fix use of function removed in Perl 5.38.0
Date: Sat, 28 Dec 2024 11:59:41 +0000
Message-ID: <368797.c2564307028@nixpkgs.nixlore.dev>
In-Reply-To: <368797@nixpkgs.nixlore.dev>
References: <368797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368797#issuecomment-2564307028
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368797`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- almanah
- evolution
- evolution-ews
- evolutionWithPlugins
- spamassassin
- spamassassin.devdoc

  :white_check_mark: 13 packages built:

- perl538Packages.EncodePunycode
- perl538Packages.EncodePunycode.devdoc
- perl538Packages.MailDMARC
- perl538Packages.MailDMARC.devdoc
- perl538Packages.NetIDNEncode
- perl538Packages.NetIDNEncode.devdoc
- perl540Packages.EncodePunycode
- perl540Packages.EncodePunycode.devdoc
- perl540Packages.MailDMARC
- perl540Packages.MailDMARC.devdoc
- perl540Packages.NetIDNEncode
- perl540Packages.NetIDNEncode.devdoc
- signing-party

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- spamassassin
- spamassassin.devdoc

  :white_check_mark: 12 packages built:

- perl538Packages.EncodePunycode
- perl538Packages.EncodePunycode.devdoc
- perl538Packages.MailDMARC
- perl538Packages.MailDMARC.devdoc
- perl538Packages.NetIDNEncode
- perl538Packages.NetIDNEncode.devdoc
- perl540Packages.EncodePunycode
- perl540Packages.EncodePunycode.devdoc
- perl540Packages.MailDMARC
- perl540Packages.MailDMARC.devdoc
- perl540Packages.NetIDNEncode
- perl540Packages.NetIDNEncode.devdoc

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- spamassassin
- spamassassin.devdoc

  :white_check_mark: 12 packages built:

- perl538Packages.EncodePunycode
- perl538Packages.EncodePunycode.devdoc
- perl538Packages.MailDMARC
- perl538Packages.MailDMARC.devdoc
- perl538Packages.NetIDNEncode
- perl538Packages.NetIDNEncode.devdoc
- perl540Packages.EncodePunycode
- perl540Packages.EncodePunycode.devdoc
- perl540Packages.MailDMARC
- perl540Packages.MailDMARC.devdoc
- perl540Packages.NetIDNEncode
- perl540Packages.NetIDNEncode.devdoc

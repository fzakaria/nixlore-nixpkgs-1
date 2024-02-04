From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: add support for building with LDAP database
Date: Sun, 04 Feb 2024 14:37:36 +0000
Message-ID: <286043.c1925777573@nixpkgs.nixlore.dev>
In-Reply-To: <286043@nixpkgs.nixlore.dev>
References: <286043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286043#issuecomment-1925777573
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Total guess but it's possible ldap support used to be enabled by default in previous versions and we bumped past a version disabling it without realizing the package didn't have ldap support anymore..

One thing you may discover though is that without a version of this package building with ldap support anymore, it may get broken without anyone noticing.

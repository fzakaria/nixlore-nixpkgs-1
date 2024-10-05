From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OpenSSL-related fixes for staging-next (2024-10-02)
Date: Sat, 05 Oct 2024 09:46:25 +0000
Message-ID: <345998.c2394999835@nixpkgs.nixlore.dev>
In-Reply-To: <345998@nixpkgs.nixlore.dev>
References: <345998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345998#issuecomment-2394999835
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't.  Right now `openssl_3_0` is defined as a deprecated alias, unfortunately :-/  Therefore some setups won't see that attribute!  (`allowAliases = false;` nixpkgs config)

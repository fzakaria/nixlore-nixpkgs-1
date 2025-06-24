From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: include poly1305 and chacha20 kernel modules for kernel < 6.15
Date: Tue, 24 Jun 2025 06:29:35 +0000
Message-ID: <418829.c2998988667@nixpkgs.nixlore.dev>
In-Reply-To: <418829@nixpkgs.nixlore.dev>
References: <418829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418829#issuecomment-2998988667
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a reasonable fix.

~But I am kind of confused as to which internal library(s) bcachefs now for crypto stuff?~

EDIT: right, it uses in kernel implementation of it instead of crypto API implementation

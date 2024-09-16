From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Mon, 16 Sep 2024 10:22:59 +0000
Message-ID: <336414.c2352529099@nixpkgs.nixlore.dev>
In-Reply-To: <336414@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#issuecomment-2352529099
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @ShamrockLee!

@doronbehar Yes, it seems like a useful function for that, especially if it needs to support both the arity-1 and arity-2 style overriding like `overrideAttrs` does. After calling this, you always have overlays, and you can work with the functions for overlays to handle them.

From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdal: fix darwin build
Date: Sun, 13 Oct 2024 23:24:59 +0000
Message-ID: <348370.c2409320301@nixpkgs.nixlore.dev>
In-Reply-To: <348370@nixpkgs.nixlore.dev>
References: <348370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348370#issuecomment-2409320301
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of the tool suite, I only use and can confirm that `kinit`, `klist`, and `kdestroy` work for my setup. I don't know what other tools included do and so I cannot confirm they work. (Though I'd be surprised if something is now broken that was not broken of course.)

From: "me-it-is" <me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: temurin-bin: cant load library from java.library.path
Date: Mon, 18 Aug 2025 05:30:14 +0000
Message-ID: <418203.c3195148912@nixpkgs.nixlore.dev>
In-Reply-To: <418203@nixpkgs.nixlore.dev>
References: <418203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418203#issuecomment-3195148912
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that all i need to do was to use the gradle from nixpkgs rather than the gradle wraper

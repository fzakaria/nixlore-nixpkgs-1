From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: refactor to fix maintainers of emacs-macport
Date: Sun, 13 Oct 2024 01:37:55 +0000
Message-ID: <348124.c2408778016@nixpkgs.nixlore.dev>
In-Reply-To: <348124@nixpkgs.nixlore.dev>
References: <348124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348124#issuecomment-2408778016
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be simpler if you made this part of the generic drv and just decided the `meta.maintainers` based on `withMacport`?

Anyhow, trouble is that I don't own a mac anymore and can't really fulfil typical maintainer duties. I can still answer some questions about macport and its integration but that's about it.

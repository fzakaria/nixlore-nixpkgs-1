From: "ekisu" <ekisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: add `openssl_1_1` dependency
Date: Tue, 23 Apr 2024 11:46:36 +0000
Message-ID: <304581.c2072082952@nixpkgs.nixlore.dev>
In-Reply-To: <304581@nixpkgs.nixlore.dev>
References: <304581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304581#issuecomment-2072082952
X-GitHub-Login: ekisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomfitzhenry I do think the package is in a broken state right now, because although the bare minimum works (reading books), anything that needs an Internet connection is broken (looking for word/Wikipedia definitions, downloading books through the Calibre integration, etc). Some of those crash the program, some just show an error message.

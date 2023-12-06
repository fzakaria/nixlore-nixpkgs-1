From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: prevent the creation of symlinks of `bin` ending with `.bat`
Date: Wed, 06 Dec 2023 13:02:44 +0000
Message-ID: <272448.c1842838296@nixpkgs.nixlore.dev>
In-Reply-To: <272448@nixpkgs.nixlore.dev>
References: <272448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272448#issuecomment-1842838296
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think of doing the opposite, selecting only `.php` symlinks and generate warnings if there is other types of symlink ?

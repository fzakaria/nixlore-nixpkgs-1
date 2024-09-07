From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] OpenSSL maintenance 2024/09
Date: Sat, 07 Sep 2024 09:16:53 +0000
Message-ID: <339614.c2335128846@nixpkgs.nixlore.dev>
In-Reply-To: <339614@nixpkgs.nixlore.dev>
References: <339614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339614#issuecomment-2335128846
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some issues in the past, where e.g. systemd failed to build with a recent OpenSSL version, I  tried to fix these.

Older discussions about updating OpenSSL default:

* https://github.com/NixOS/nixpkgs/pull/244893
* https://github.com/NixOS/nixpkgs/pull/221206

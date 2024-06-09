From: "ramsey" <ramsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: restore patch for libxml2 on darwin
Date: Sun, 09 Jun 2024 19:18:13 +0000
Message-ID: <318536.c2156746588@nixpkgs.nixlore.dev>
In-Reply-To: <318536@nixpkgs.nixlore.dev>
References: <318536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318536#issuecomment-2156746588
X-GitHub-Login: ramsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I asked @nielsdos, and I'm waiting for some feedback from @ramsey @patrickallaert to see if that patch can be backported. It would be a pity if we couldn't.

PHP 8.1 is in security maintenance  and regression fix mode. Unless the patch addresses a security concern or a regression introduced in a prior bug fix, we aren't able to backport the patch.

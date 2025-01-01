From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.nbmake: disable parallelism
Date: Wed, 01 Jan 2025 13:58:53 +0000
Message-ID: <369950.c2567020770@nixpkgs.nixlore.dev>
In-Reply-To: <369950@nixpkgs.nixlore.dev>
References: <369950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369950#issuecomment-2567020770
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nbmake build looks fairly stable on hydra, so I'd be opposed to disabling its test suite completely. And even the python311 package is cached for me right now.

![image](https://github.com/user-attachments/assets/1822f589-1a21-4730-8b92-59a55bad9940)

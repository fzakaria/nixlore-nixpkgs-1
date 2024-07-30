From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: php-simplexml-8.1.2
Date: Tue, 30 Jul 2024 20:02:06 +0000
Message-ID: <331126.c2259112549@nixpkgs.nixlore.dev>
In-Reply-To: <331126@nixpkgs.nixlore.dev>
References: <331126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331126#issuecomment-2259112549
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#330895 fixed "lsp-plugins build failure" (it does not depend on php 8.1 version now)
If your system update depends on `php81Extensions.simplexml` in some other way it won't help.
`php81Extensions.simplexml` does not build on current master as of 6f7b49693171ecb95534017c51bb28628042075b (2024-07-30T19:50:23Z)

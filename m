From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shadowsocks minimal config does not work
Date: Sat, 13 Apr 2024 19:35:06 +0000
Message-ID: <302326.c2053739805@nixpkgs.nixlore.dev>
In-Reply-To: <302326@nixpkgs.nixlore.dev>
References: <302326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302326#issuecomment-2053739805
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by ss-libev's encryption method requiring a password but not set.

Refined the assertion in fix pr.

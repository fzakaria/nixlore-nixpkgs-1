From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.firefox.nativeMessagingHosts not working
Date: Tue, 02 Apr 2024 09:26:49 +0000
Message-ID: <281710.c2031506760@nixpkgs.nixlore.dev>
In-Reply-To: <281710@nixpkgs.nixlore.dev>
References: <281710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-2031506760
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@getreu, can you try removing `firefox-esr` from `packages`? I suspect it'll work fine when that is removed, as the `firefox-esr` in `packages` is shadowing the one from `programs.firefox.package`, which is then wrapped with the native messengers.

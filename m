From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alpaca: Not using system GTK theme on NixOS
Date: Tue, 30 Jul 2024 15:44:42 +0000
Message-ID: <331087.c2258663523@nixpkgs.nixlore.dev>
In-Reply-To: <331087@nixpkgs.nixlore.dev>
References: <331087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331087#issuecomment-2258663523
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I've tried with `unset GTK_THEME`, and it behaves the same. But there are probably other applications that behave similarly, because I set this environment variable a long time ago for similar reasons. I will try to read its source code later. (this may also be caused by me setting XDG paths)

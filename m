From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki-bin: Qt fatal: Cannot mix incompatible Qt library (6.6.2) with this library (6.6.1)
Date: Sun, 24 Mar 2024 20:20:27 +0000
Message-ID: <298187.c2016931977@nixpkgs.nixlore.dev>
In-Reply-To: <298187@nixpkgs.nixlore.dev>
References: <298187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298187#issuecomment-2016931977
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok I think I found the culprit. I ran `anki-bin` under plasma6 and got the same incompatible QT library error as the OP. Then installed and booted into Pantheon instead where it runs fine. So seems to be plasma6 specific.

Forgot to mention that I'm running on X.org with i3

From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: ensure latest plugins are used
Date: Wed, 20 Dec 2023 21:53:28 +0000
Message-ID: <275520.c1865192579@nixpkgs.nixlore.dev>
In-Reply-To: <275520@nixpkgs.nixlore.dev>
References: <275520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275520#issuecomment-1865192579
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, in my config, it only says:
```
[Plugins_GTK3]
address_keeper.so
attachwarner.so
libravatar.so
managesieve.so
notification.so
pgpcore.so
pgpinline.so
pgpmime.so
```
without any absolute paths. I wonder why that is/how I did that.

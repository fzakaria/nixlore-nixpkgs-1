From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_u-config_0.33.1_=E2=86=92_0.33.3?=
Date: Sun, 06 Apr 2025 20:17:52 +0000
Message-ID: <396636.c2781632462@nixpkgs.nixlore.dev>
In-Reply-To: <396636@nixpkgs.nixlore.dev>
References: <396636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396636#issuecomment-2781632462
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@marcin-serwin](https://github.com/marcin-serwin)’s PR sets `PKG_CONFIG_LIBDIR` to `/var/empty` whereas I opted to set it to an empty string.

I think you may accidentally pick up `.pc` file laying in the working directory with empty path but I'd have to double check if that's true.

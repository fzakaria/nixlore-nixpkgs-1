From: "Hentioe" <Hentioe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: add missing glib-networking dependency
Date: Sat, 21 Sep 2024 18:11:25 +0000
Message-ID: <315104.c2365274456@nixpkgs.nixlore.dev>
In-Reply-To: <315104@nixpkgs.nixlore.dev>
References: <315104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315104#issuecomment-2365274456
X-GitHub-Login: Hentioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for wasting time, after repeated testing and confirmation, there should be no problem, including the generated autostart entry.

It seems to be caused by the old autostart entry. I cleaned it up and everything worked fine.😅

From: "500InternalError" <500InternalError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus module should not set `GTK_IM_MODULE = "ibus"` under gnome
Date: Mon, 01 Apr 2024 02:36:54 +0000
Message-ID: <300597.c2029057750@nixpkgs.nixlore.dev>
In-Reply-To: <300597@nixpkgs.nixlore.dev>
References: <300597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300597#issuecomment-2029057750
X-GitHub-Login: 500InternalError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [this post](https://discuss.kde.org/t/ibus-issue-with-wayland/3680), it seems that this variable should not be set when you're under wayland, not just gnome.

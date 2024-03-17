From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Sun, 17 Mar 2024 22:39:34 +0000
Message-ID: <276937.c2002641932@nixpkgs.nixlore.dev>
In-Reply-To: <276937@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#issuecomment-2002641932
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like `qtWrapperArgs` approach much better, thanks for suggesting!

BTW, I know very little about qt, but shouldn't that kind of thing be the default? If you grep for `QT_QPA_PLATFORM_PLUGIN_PATH` there's a couple of other packages doing what we do here. Also, seems like many people that run full desktop environments never hit it as they have some more env variables set up that are not present in my xmonad setup.

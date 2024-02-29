From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 6 is unable to pick up plugins on non-NixOS
Date: Thu, 29 Feb 2024 04:09:02 +0000
Message-ID: <270028.c1970360524@nixpkgs.nixlore.dev>
In-Reply-To: <270028@nixpkgs.nixlore.dev>
References: <270028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270028#issuecomment-1970360524
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The logic with environment variables is usually local ones overriding global ones... 

Well yes, but I feel the situation is a bit different here in nixpkgs, since environment variable is the primary means of locating plugins.

> Isn't the only use-case of plugins from PATH to be the last resort when QT_PLUGIN_PATH doesn't contain needed plugins?

cc @NixOS/qt-kde

From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: disable update notification
Date: Mon, 02 Sep 2024 18:28:03 +0000
Message-ID: <338703.c2325183731@nixpkgs.nixlore.dev>
In-Reply-To: <338703@nixpkgs.nixlore.dev>
References: <338703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338703#issuecomment-2325183731
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well you are supposed to be getting the browser updates, even on a nixos-stable channel, unless you don't update your system at all.

I am happy to accept a bool flag as an override, `disableAutoUpdate` which will default to `false`. Turning it on would apply this. Current PR changes just forces the flag to user.

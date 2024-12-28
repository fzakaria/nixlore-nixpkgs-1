From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gconf-3.2.6 and ORBit2-2.14.19 after staging-next 2024-12-04 #361878
Date: Sat, 28 Dec 2024 16:46:49 +0000
Message-ID: <367694.c2564377936@nixpkgs.nixlore.dev>
In-Reply-To: <367694@nixpkgs.nixlore.dev>
References: <367694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367694#issuecomment-2564377936
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's ask `yandex-browser` maintainers @dan4ik605743 and @ionutnechita: looks like the only `gnome2` dependency is `gnome2.GConf`. Could it be that upstream migrated off it and it could be just removed from the inputs?

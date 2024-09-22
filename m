From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 2.2.1
Date: Sun, 22 Sep 2024 06:42:45 +0000
Message-ID: <340257.c2365559154@nixpkgs.nixlore.dev>
In-Reply-To: <340257@nixpkgs.nixlore.dev>
References: <340257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340257#issuecomment-2365559154
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really get what it may be doing, I need to do more research into that

tldr. it's not only vendoring ffmpeg blobs, but also scrcpy-server and adb in git submodules. This is very suspicious, because adb is a privileged operation for android, and scrcpy-server will be installed on the android system. Some users may not notice these pre-built binaries hidden in this open source project.

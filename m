From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `--enable-wayland-ime` with `--enable-wayland-ime=true` for the arguments to properly work
Date: Tue, 03 Dec 2024 14:46:47 +0000
Message-ID: <361341.c2514777298@nixpkgs.nixlore.dev>
In-Reply-To: <361341@nixpkgs.nixlore.dev>
References: <361341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361341#issuecomment-2514777298
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure about the syntax here, every example online seems to be just `--enable-wayland-ime`, perhaps we should let the electron and chromium maintainers have a look? 

The fix seems to work though.

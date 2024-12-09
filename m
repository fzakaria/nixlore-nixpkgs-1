From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marktext: build from source
Date: Mon, 09 Dec 2024 03:03:57 +0000
Message-ID: <354253.c2526707062@nixpkgs.nixlore.dev>
In-Reply-To: <354253@nixpkgs.nixlore.dev>
References: <354253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354253#issuecomment-2526707062
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above behavior is only reproduced in wayland mode. Considering that the old marktext doesn't support wayland with ozone platform hint or `--enable-features=UseOzonePlatform --ozone-platform=wayland`, I don't think this is a regression, and we can investigate further to fix it.

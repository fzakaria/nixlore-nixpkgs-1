From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rakarrack: fix ALSA plugins load path
Date: Sun, 03 Nov 2024 18:42:23 +0000
Message-ID: <273181.c2453536612@nixpkgs.nixlore.dev>
In-Reply-To: <273181@nixpkgs.nixlore.dev>
References: <273181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273181#issuecomment-2453536612
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst Thanks for reviewing. With the `alsa-lib-with-plugins` wrapper being merged, I think https://github.com/NixOS/nixpkgs/pull/278293 is the better solution for the loading issue, though.

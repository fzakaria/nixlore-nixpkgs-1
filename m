From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: LWJGL fails to locate libGL.so
Date: Tue, 14 Nov 2023 21:49:15 +0000
Message-ID: <267463.c1811378298@nixpkgs.nixlore.dev>
In-Reply-To: <267463@nixpkgs.nixlore.dev>
References: <267463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267463#issuecomment-1811378298
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you confirm that the java binary used by the game is a _good_ one by auto-detecting it in the settings again? Note that the Java binary path will be outdated, every time there is a major rebuild of Nixpkgs that'd cause java to rebuild.

Good call, that seems to have been the issue. Thanks!
Although I must admit that I don't fully understand why the old version of prismlauncher works with the old java when I'm still using the same drivers in both cases. Now I'm wondering whether there is a way to skip having to redetect java every now and then..

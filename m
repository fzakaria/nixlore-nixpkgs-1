From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hello: "`GLIBC_2.38' not found" when using LD_PRELOAD with the host system's libstdc++ (higher than nixpkgs')
Date: Mon, 06 Nov 2023 18:50:50 +0000
Message-ID: <287764.c1937002644@nixpkgs.nixlore.dev>
In-Reply-To: <287764@nixpkgs.nixlore.dev>
References: <287764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287764#issuecomment-1937002644
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't that just shift the failures to post-install? (after the installer has told the user they have a working install)

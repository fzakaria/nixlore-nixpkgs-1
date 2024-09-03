From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: init at 0.9.0
Date: Tue, 03 Sep 2024 16:16:44 +0000
Message-ID: <338470.c2326928381@nixpkgs.nixlore.dev>
In-Reply-To: <338470@nixpkgs.nixlore.dev>
References: <338470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338470#issuecomment-2326928381
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a few extra dependencies inside of buildFHSEnv, so that it can be used by Runescape 3. Need input on this, as this is my first pull request and we had to do some odd stuff with the rpath, so I'm wondering if libcef itself should also be changed to be more extensible (ie. using autoPatchelfHook, I could not make it work using it so we had to override rpath in the install phase which is not great).

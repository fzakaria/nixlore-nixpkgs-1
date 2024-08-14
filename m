From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `everest-mons`: Missing dependency
Date: Wed, 14 Aug 2024 18:33:54 +0000
Message-ID: <334434.c2289566171@nixpkgs.nixlore.dev>
In-Reply-To: <334434@nixpkgs.nixlore.dev>
References: <334434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334434#issuecomment-2289566171
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know whether there is a convenient proper way to do this. How mons works is to run a binary (MonoInstaller) in a subprocess. I could make the subprocess use steam-run, but I don't want the package to depend on steam-run.

From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fnott: 1.5.0 -> 1.6.0
Date: Tue, 16 Jul 2024 04:43:02 +0000
Message-ID: <318401.c2230008936@nixpkgs.nixlore.dev>
In-Reply-To: <318401@nixpkgs.nixlore.dev>
References: <318401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318401#issuecomment-2230008936
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some digging and could not find an easy way to override the `install_dir`. In addition, the dbus package in nixpkgs sets the `datadir` variable to `/etc` so there isn't a way to trigger the default value even when setting the `datadir` option. I naively thought there must be some nice way to accomplish this but it seems the intended way is indeed passing through a config backend. In which case I agree with you that passing the environment variable is cleaner.

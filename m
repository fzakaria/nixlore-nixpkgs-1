From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto-cpufreq: No such file or directory: '/usr/local/share/auto-cpufreq/scripts/cpufreqctl.sh'
Date: Tue, 14 Jan 2025 11:56:16 +0000
Message-ID: <373710.c2589722804@nixpkgs.nixlore.dev>
In-Reply-To: <373710@nixpkgs.nixlore.dev>
References: <373710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373710#issuecomment-2589722804
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

are these `.orig` files supposed to exists here?
```shellsession
$ find /nix/store/cijc2xmb362isj4ngljaz9anz44dgfkr-python3.12-auto-cpufreq-2.5.0/ -type f -name '*\.orig'
/nix/store/cijc2xmb362isj4ngljaz9anz44dgfkr-python3.12-auto-cpufreq-2.5.0/lib/python3.12/site-packages/auto_cpufreq/bin/auto_cpufreq.py.orig
/nix/store/cijc2xmb362isj4ngljaz9anz44dgfkr-python3.12-auto-cpufreq-2.5.0/lib/python3.12/site-packages/auto_cpufreq/core.py.orig
```

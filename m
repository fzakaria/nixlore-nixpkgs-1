From: "ericr3r" <ericr3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: 6.9.2.1563 -> 6.10.1.1661
Date: Wed, 15 Jan 2025 14:33:55 +0000
Message-ID: <360804.c2593024570@nixpkgs.nixlore.dev>
In-Reply-To: <360804@nixpkgs.nixlore.dev>
References: <360804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360804#issuecomment-2593024570
X-GitHub-Login: ericr3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds It looks like the 5.6.9 is the latest for 32 bit. the output of `pkgs/by-name/en/enpass/update_script.py` is:

```
DEBUG:root:Path to version file: /home/eric/projects/nixpkgs/pkgs/by-name/en/enpass/data.json
INFO:root:Current Version for amd64 is 6.11.6.1833
DEBUG:urllib3.connectionpool:Starting new HTTPS connection (1): apt.enpass.io:443
DEBUG:urllib3.connectionpool:https://apt.enpass.io:443 "GET /dists/stable/main/binary-amd64/Packages.gz HTTP/11" 200 6666
INFO:root:Current Version for i386 is 5.6.9
DEBUG:urllib3.connectionpool:Starting new HTTPS connection (1): apt.enpass.io:443
DEBUG:urllib3.connectionpool:https://apt.enpass.io:443 "GET /dists/stable/main/binary-i386/Packages.gz HTTP/11" 200 2692
INFO:root:#### No update found ####
```

> is it possible to bump the 32 bit version too?

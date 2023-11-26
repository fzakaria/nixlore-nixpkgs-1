From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nikto: 2.2.0 -> 2.5.0
Date: Sun, 26 Nov 2023 09:32:35 +0000
Message-ID: <269949.c1826734613@nixpkgs.nixlore.dev>
In-Reply-To: <269949@nixpkgs.nixlore.dev>
References: <269949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269949#issuecomment-1826734613
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me on x86-64 as well.

```bash
...ew/pr-269949-1]$ ./results/nikto/bin/nikto -h 192.168.1.1
- Nikto v2.5.0
---------------------------------------------------------------------------
+ Target IP:          192.168.1.1
+ Target Hostname:    192.168.1.1
+ Target Port:        80
+ Start Time:         2023-11-26 10:31:50 (GMT1)
---------------------------------------------------------------------------
+ Server: No banner retrieved
[...]
``

From: "iliayar" <iliayar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyprland: init at 1.4.1
Date: Thu, 26 Oct 2023 18:15:59 +0000
Message-ID: <263010.c1781610481@nixpkgs.nixlore.dev>
In-Reply-To: <263010@nixpkgs.nixlore.dev>
References: <263010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263010#issuecomment-1781610481
X-GitHub-Login: iliayar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure where to put it. changing permissions in `postInstall`. The file is not executable now: 
```shell
nixpkgs master* λ ls -la result/lib/python3.11/site-packages/pyprland/command.py
.r--r--r-- 8.1k root  1 Jan  1970 result/lib/python3.11/site-packages/pyprland/command.py
```

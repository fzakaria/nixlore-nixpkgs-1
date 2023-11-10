From: "bamhm182" <bamhm182@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: 2023.7.2 -> 2023.10.2.5
Date: Fri, 10 Nov 2023 19:29:41 +0000
Message-ID: <266272.c1806323097@nixpkgs.nixlore.dev>
In-Reply-To: <266272@nixpkgs.nixlore.dev>
References: <266272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266272#issuecomment-1806323097
X-GitHub-Login: bamhm182
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux

##### Possible improvements

- Not the newest version of the software at the time of the PR.

##### Comments

This runs properly for me on my x86_64-linux box, but I'm wondering why you went with 2023.10.2.5 vs 2023.10.3.3, which looks like it was released at the same time. 2023.10.3.4 is also out now, but Burp Suite updates so frequently that it'd be hard to keep on top of the latest version all the time.

Thanks for the PR! Hopefully it gets accepted soon.

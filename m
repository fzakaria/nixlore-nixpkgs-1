From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.basedmypy: init at 2.8.1
Date: Mon, 23 Dec 2024 10:00:20 +0000
Message-ID: <364818.c2559343110@nixpkgs.nixlore.dev>
In-Reply-To: <364818@nixpkgs.nixlore.dev>
References: <364818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364818#issuecomment-2559343110
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, this probably should be exported top-level too similar to mypy, but I don't know how to do this (`rg 'mypy ='` didn't show much)

![image](https://github.com/user-attachments/assets/00b9a2d8-89fe-4241-8ca5-910565336ed5)

(I mean, both top-level and python3Packages should be available for basedmypy)

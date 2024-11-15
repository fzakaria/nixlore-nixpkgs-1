From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages_latest.nodejs
Date: Fri, 15 Nov 2024 09:17:30 +0000
Message-ID: <355919.c2478312960@nixpkgs.nixlore.dev>
In-Reply-To: <355919@nixpkgs.nixlore.dev>
References: <355919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355919#issuecomment-2478312960
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does niceness on NixOS work differently than on most Unix systems?

I don't think it is. But I am not entirely sure.

> If it's indeed different, what's the returned value of `require('node:os').type()` on NixOS systems?

@LiviaMedeiros 

![image](https://github.com/user-attachments/assets/9839f4b0-110c-4f15-9ab5-25f7c80d1340)


EDIT: I tried running `node` seperately on my system, it assigns 16 nice value to the node interpreter.

From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wechat-uos: cannot launch: Segmentation fault
Date: Sun, 18 Aug 2024 06:56:14 +0000
Message-ID: <327860.c2295144029@nixpkgs.nixlore.dev>
In-Reply-To: <327860@nixpkgs.nixlore.dev>
References: <327860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327860#issuecomment-2295144029
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After building for days, I can now determine, it is #316761 that broken wechat-uos. The last commit that could run on master is  e64186cc27ea78d0a958651b2655e378fe5e1179

![image](https://github.com/user-attachments/assets/4d9ae629-b6c3-4b8a-9459-5536a4953ac0)

Also CC @xddxdd

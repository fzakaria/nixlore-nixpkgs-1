From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: 1.8.2 -> 2.0.0
Date: Fri, 10 Nov 2023 13:39:02 +0000
Message-ID: <266262.c1805742756@nixpkgs.nixlore.dev>
In-Reply-To: <266262@nixpkgs.nixlore.dev>
References: <266262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266262#issuecomment-1805742756
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can partly reproduce the issue on my system:
```
/result/bin/apx --version
Unable to read config file:
        Config File "apx" Not Found in "[/home/nickcao/Projects/nixpkgs/config /home/nickcao/Projects/config /home/nickcao/.config/apx /etc/apx /usr/share/apx]"
```
Maybe you have some leftover configuration files?

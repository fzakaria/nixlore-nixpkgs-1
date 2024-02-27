From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: init at 3.8.0
Date: Tue, 27 Feb 2024 08:38:51 +0000
Message-ID: <290113.r1902858531@nixpkgs.nixlore.dev>
In-Reply-To: <290113@nixpkgs.nixlore.dev>
References: <290113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290113#pullrequestreview-1902858531
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 290113` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ophcrack-cli

  1 package built:

- rainbowcrack

logs
```
checking for sys/select.h... yes
checking for sys/socket.h... yes
checking whether byte ordering is bigendian... no
checking for pthread_mutex_init in -lpthread... yes
checking for libssl... configure: error: Cannot find ssl libraries

```

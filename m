From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_6_10.sysdig
Date: Mon, 22 Jul 2024 21:00:34 +0000
Message-ID: <329233.c2243806938@nixpkgs.nixlore.dev>
In-Reply-To: <329233@nixpkgs.nixlore.dev>
References: <329233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329233#issuecomment-2243806938
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, seems this is the error:

```
/build/source/build/driver/src/main.c: In function 'drop_nostate_event':
/build/source/build/driver/src/main.c:1653:22: error: implicit declaration of function 'fd_is_open'; did you mean 'finish_open'? [-Werror=implicit-function-declaration]
 1653 |                     !fd_is_open(close_fd, fdt)
      |                      ^~~~~~~~~~
      |                      finish_open
```

From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Fri, 20 Sep 2024 04:55:22 +0000
Message-ID: <341219.c2362821871@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2362821871
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
fabian@nixos ~/D/O/n/main (main)> LD_DEBUG=libs steam &> debug_steam.log
fabian@nixos ~/D/O/n/main (main)> wc -l debug_steam.log
4307 debug_steam.log
fabian@nixos ~/D/O/n/main (main)> steam-run bash

[fabian@nixos:~/Development/Open/nixpkgs/main]$ LD_DEBUG=libs steam &> debug_steam.bash.log

[fabian@nixos:~/Development/Open/nixpkgs/main]$ wc -l debug_steam.bash.log
3881 debug_steam.bash.log

[fabian@nixos:~/Development/Open/nixpkgs/main]$
```

[debug_steam.bash.log](https://github.com/user-attachments/files/17069984/debug_steam.bash.log)
[debug_steam.log](https://github.com/user-attachments/files/17069985/debug_steam.log)

From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gns3-server: ubridge doesn't work
Date: Fri, 01 Mar 2024 06:14:59 +0000
Message-ID: <292258.c1972578406@nixpkgs.nixlore.dev>
In-Reply-To: <292258@nixpkgs.nixlore.dev>
References: <292258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292258#issuecomment-1972578406
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it has something to do with systemd dynamic users, created gns3 user normally, and the wrapper seems to be working. 

However, there is another error now:
```
Could not start auxiliary console process: [Errno 2] No such file or directory: 'script'
```

Not sure if related to dynamic user removal, or unrelated to above yet.

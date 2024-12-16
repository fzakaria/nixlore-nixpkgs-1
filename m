From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AD-miner: 1.6.1, 1.7.0 always fails to render report with permission denied errors
Date: Mon, 16 Dec 2024 17:35:46 +0000
Message-ID: <365638.c2546242987@nixpkgs.nixlore.dev>
In-Reply-To: <365638@nixpkgs.nixlore.dev>
References: <365638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365638#issuecomment-2546242987
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to do a fix but I believe it's a bit dirty, I also saw that neo4j should be pinned, it seems that the results are not showing up despite the permission error being workaround for now, I'm getting this next error :
``` 
[+] Your neo4j database uses neo4j version 5.19.0
[!] Your neo4j database version must be 4.4.X in order to fully use AD Miner
```

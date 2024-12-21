From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddnet: 18.7 -> 18.8.2
Date: Sat, 21 Dec 2024 20:30:10 +0000
Message-ID: <367045.c2558232317@nixpkgs.nixlore.dev>
In-Reply-To: <367045@nixpkgs.nixlore.dev>
References: <367045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367045#issuecomment-2558232317
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last log line of the darwin builds:
```
error: install_name_tool: can't open file: /nix/store/x11xd2ip2jsiq2g58jx1cxqymx5jjpvy-ddnet-18.8.2/bin/DDNet (No such file or directory)
```

It seems that's because of darwin binaries are in a different location. IDK, I just maintain the workflow :v 

BTW full logs are in the artifacts section of the workflow.

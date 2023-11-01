From: "BruceBoterf" <BruceBoterf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq window turns blank after launch
Date: Wed, 01 Nov 2023 20:31:38 +0000
Message-ID: <264531.c1789633480@nixpkgs.nixlore.dev>
In-Reply-To: <264531@nixpkgs.nixlore.dev>
References: <264531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264531#issuecomment-1789633480
X-GitHub-Login: BruceBoterf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reindexing isn't all that bad [instructions on how to re-index logseq](https://docs.logseq.com/#/page/63500411-87b0-4d62-a9ac-5b5418bc3201)

which seems to run just fine, but on restart of the app, same issue:
```
Search index error, please manually delete “/home/mboterf/.config/Logseq/search/local”:
Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
```

Edit: the errors happen immediately after running the command

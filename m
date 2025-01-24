From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: fix read-only cache dir
Date: Fri, 24 Jan 2025 11:48:30 +0000
Message-ID: <376364.c2612338092@nixpkgs.nixlore.dev>
In-Reply-To: <376364@nixpkgs.nixlore.dev>
References: <376364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376364#issuecomment-2612338092
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbraud yes please merge.
Tested on linux and darwin.
Output:
```
❯ ./result/bin/Microsoft.CodeAnalysis.LanguageServer --logLevel=Information --extensionLogDirectory=/tmp
{"pipeName":"/tmp/e7c9cb7c.sock"}
```

Cache:
```
❯ ls -lah ~/.cache/roslyn/
Permissions Size User   Date Modified Name
drwxr-xr-x     - konrad 24 sty 12:20   '.NET 9'
```

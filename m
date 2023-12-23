From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoconf: 2.71 -> 2.72
Date: Sat, 23 Dec 2023 18:08:36 +0000
Message-ID: <276343.c1868343801@nixpkgs.nixlore.dev>
In-Reply-To: <276343@nixpkgs.nixlore.dev>
References: <276343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276343#issuecomment-1868343801
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least `editline` fails to run `configure` with the following error:

```
checking for perror... yes
./configure: line 13921: syntax error near unexpected token `;;'
./configure: line 13921: ` ;;'
```

As if `case/esac` generated shell code is invalid.

From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memos: 0.13.2 -> 0.21.0
Date: Mon, 15 Apr 2024 17:57:37 +0000
Message-ID: <304264.c2057500358@nixpkgs.nixlore.dev>
In-Reply-To: <304264@nixpkgs.nixlore.dev>
References: <304264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304264#issuecomment-2057500358
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the issue, but now buf is not working
```
       > npm ERR! command sh -c cd ../proto && buf generate
       > npm ERR! Failure: the server hosted at that remote is unavailable.
```
could it be because buf can't access network in the environment?

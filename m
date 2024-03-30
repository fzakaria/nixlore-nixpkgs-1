From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] ocenaudio: fix url
Date: Sat, 30 Mar 2024 08:00:46 +0000
Message-ID: <297506.c2027960192@nixpkgs.nixlore.dev>
In-Reply-To: <297506@nixpkgs.nixlore.dev>
References: <297506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297506#issuecomment-2027960192
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unable to backport because of this error

```
substituteStream(): ERROR: Invalid command line argument: --replace-fail
```

probably because `--replace-fail` is not available in 23.11

From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: Fix build on FreeBSD native + cross
Date: Wed, 15 May 2024 06:22:36 +0000
Message-ID: <311761.c2111673627@nixpkgs.nixlore.dev>
In-Reply-To: <311761@nixpkgs.nixlore.dev>
References: <311761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311761#issuecomment-2111673627
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the second line removed it builds fine but does not function:
```
$ diff <(cat /etc/passwd) <(cat /etc/passwd)
diff: /dev/fd/63: No such file or directory
```

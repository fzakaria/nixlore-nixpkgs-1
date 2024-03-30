From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.k3b: add dynamically loaded dependencies
Date: Sat, 30 Mar 2024 00:12:18 +0000
Message-ID: <299695.c2027836973@nixpkgs.nixlore.dev>
In-Reply-To: <299695@nixpkgs.nixlore.dev>
References: <299695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299695#issuecomment-2027836973
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3b now appears to be completely broken:
```console
$ k3b
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: k3b: no version information available (required by k3b)
k3b: symbol lookup error: k3b: undefined symbol: , version
```

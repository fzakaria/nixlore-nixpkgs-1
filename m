From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: switch instances of lib.teams.*.members to the new meta.teams attribute
Date: Sat, 26 Apr 2025 05:13:08 +0000
Message-ID: <400458.c2831860658@nixpkgs.nixlore.dev>
In-Reply-To: <400458@nixpkgs.nixlore.dev>
References: <400458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400458#issuecomment-2831860658
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did the diff with the tool you used to triple check (I just used a diff -u before):

```
$ json-diff ./result/old-maintainer-results ./result/new-maintainer-results  > diff2
$ sha256sum diff1 diff2
9bdce99657f532062d7cbf2e4b21b7b2cd452e4db5522e98d586b7d161873b5d  diff1
9bdce99657f532062d7cbf2e4b21b7b2cd452e4db5522e98d586b7d161873b5d  diff2
```

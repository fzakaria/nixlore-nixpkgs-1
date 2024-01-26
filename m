From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Fri, 26 Jan 2024 20:42:10 +0000
Message-ID: <282912.c1912670006@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-1912670006
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And agree that the problem looks isolated to that package; after a successful (due to no-sandbox) build of `pytest-django`, this PR works a treat:

```console
$ nix build --rebuild  .#healthchecks
$ echo $?
0
```

So this seems good to go to me. I'll look for / open a separate issue. Thank you again!

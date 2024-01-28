From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Sun, 28 Jan 2024 16:47:25 +0000
Message-ID: <282912.c1913657039@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-1913657039
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that https://github.com/NixOS/nixpkgs/pull/284401 is merged, after a rebase:

```console
$ nix build --rebuild .#healthchecks
$ echo $?
0
```

FWIW I've been running hc-3.1 from this PR on my Pi for the past few days and it's been working brilliantly -- thank you again!

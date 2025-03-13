From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.14.0-1.25074.7 -> 4.14.0-2.25120.5
Date: Thu, 13 Mar 2025 14:34:36 +0000
Message-ID: <388037.c2721485157@nixpkgs.nixlore.dev>
In-Reply-To: <388037@nixpkgs.nixlore.dev>
References: <388037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388037#issuecomment-2721485157
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, after checking out those PRs it indeed should be a workaround but I have:
```
❯ cat ~/.netrc
───────┬─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
       │ File: /home/konrad/.netrc   <EMPTY>
```
and fetch still fails silently after configurationPhase with a non-zero exit code.
I'll try to take a closer look later

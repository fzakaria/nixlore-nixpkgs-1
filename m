From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: install zsh completion
Date: Sat, 16 Mar 2024 21:39:02 +0000
Message-ID: <294003.r1941335026@nixpkgs.nixlore.dev>
In-Reply-To: <294003@nixpkgs.nixlore.dev>
References: <294003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294003#pullrequestreview-1941335026
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hey, I've tested and built it locally:

1 package built:
vagrant

Result of `nixpkgs-review pr 294003` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- vagrant

---

One issue occurred (reproducible) on auto-completing "vagrant autocomplete<tab>":

![Screenshot from 2024-03-16 22-35-00](https://github.com/NixOS/nixpkgs/assets/17243347/064e0290-a036-475c-9c1a-cf24df9a341b)

But as it's still a massive improvement for zsh-users and a less common used option I would still approve it 👍🏻 (didn't look upstream or if a general update is available that might fix it)

Reviewed-by: SebTM <SebTM@users.noreply.github.com>

From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update cursor to 0.44.11, add multi-platform support, modify update sh
Date: Sat, 11 Jan 2025 18:50:03 +0000
Message-ID: <371260.c2585374386@nixpkgs.nixlore.dev>
In-Reply-To: <371260@nixpkgs.nixlore.dev>
References: <371260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371260#issuecomment-2585374386
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the silence, I had a ghastly stomach bug.

Can you run this and let me know what you see? 

```sh
git switch cursor-add-platforms
git log -n 8
```
This will show the last eight commits in the branch. (Here's the documentation: https://git-scm.com/docs/git-log)

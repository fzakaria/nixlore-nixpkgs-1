From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update cursor to 0.44.11, add multi-platform support, modify update sh
Date: Sun, 12 Jan 2025 20:39:23 +0000
Message-ID: <371260.c2585908828@nixpkgs.nixlore.dev>
In-Reply-To: <371260@nixpkgs.nixlore.dev>
References: <371260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371260#issuecomment-2585908828
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we're stuck struggling with git, and I would like to get you through the PR process (so you can see the whole thing), let's do this:
1. Bring `master` up to date
2. Create a new branch with just your edit to `nix-maintainers.nix`
3. Submit it as a PR.

```sh
git switch master
git fetch upstream master
git checkout -b add-aspaulding
```

Then edit the maintainers file again (sorry), save it, and push your changes. Then create a PR from that and let me know about it so I can approve.

After that, we can finish the multi-platform support.

Also, I'm going to push some changes to `code-cursor` so the update script knows how to handle multiple platforms (with co-authoring credit to you) and it will help to have you in the maintainers file.

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chrony: 4.5 -> 4.6.1; move to by-name
Date: Wed, 09 Oct 2024 18:45:23 +0000
Message-ID: <346858.c2403064093@nixpkgs.nixlore.dev>
In-Reply-To: <346858@nixpkgs.nixlore.dev>
References: <346858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346858#issuecomment-2403064093
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Independently of the above though, we do have a new codeowner validator CI check, which is now detecting a problem with this PR:

```
    [err] line 229: "/pkgs/tools/networking/chrony" does not match any files in repository
```

You'll need to change this line to fix that: https://github.com/NixOS/nixpkgs/blob/bf3905af38e80e6b804ee9f686a98783e621de7c/.github/CODEOWNERS#L229

This would fit well into the first commit (you can do `git rebase -i` to amend a change to the first commit, see [here](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for a tutorial if you don't know about it already)

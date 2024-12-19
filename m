From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] color-scheme-generator: init at 0.9.2.1
Date: Thu, 19 Dec 2024 23:45:48 +0000
Message-ID: <362977.r2516427582@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977#pullrequestreview-2516427582
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nikolaizombie1, the package itself LGTM right now, but it seems there are some issues with the git history. Could you squash this down to the maintainer list commit and the addition of the package? There are also some extra changes to maintainer's list that I'm not sure need to be there

I would recommend rebasing onto the latest `master` branch before squashing, like so

```console
$ git fetch origin master
$ git rebase -i origin/master
```

And feel free to reach out if you have any trouble with this :)

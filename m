From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-autoshare: init at 1.0.0b6
Date: Fri, 12 Jul 2024 07:23:15 +0000
Message-ID: <310093.c2224983239@nixpkgs.nixlore.dev>
In-Reply-To: <310093@nixpkgs.nixlore.dev>
References: <310093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310093#issuecomment-2224983239
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed a new fix that will let it work by default.

One more question. In upstream [installation docs](https://github.com/acsone/git-autoshare?tab=readme-ov-file#installation) they suggest to wrap git, so that `git clone` gets converted into `git autoshare-clone` automatically. It would be nice to provide such script. How do you think it should be done?

From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-instafix: init at 0.2.1
Date: Thu, 21 Dec 2023 07:42:47 +0000
Message-ID: <275402.c1865788338@nixpkgs.nixlore.dev>
In-Reply-To: <275402@nixpkgs.nixlore.dev>
References: <275402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275402#issuecomment-1865788338
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you talk a bit about this particular git-fixup project ([link](https://github.com/quodlibetor/git-fixup))? It is made mostly by a single author, with the last commit from more than a year ago. Contrast this with https://github.com/keis/git-fixup, which seems to be receiving semi-regular updates, with multiple contributors.

I would propose either
- switching to https://github.com/keis/git-fixup unless you depend on some specific feature of this rust version,
- or renaming this to something else, so that if someone in the future wants to package https://github.com/keis/git-fixup, it can get the `git-fixup` name.

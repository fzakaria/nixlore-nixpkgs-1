From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmuxPlugins.extrakto: unstable-2021-04-04 -> 0-unstable-2024-08-25
Date: Thu, 10 Oct 2024 14:55:02 +0000
Message-ID: <338786.r2360642737@nixpkgs.nixlore.dev>
In-Reply-To: <338786@nixpkgs.nixlore.dev>
References: <338786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338786#pullrequestreview-2360642737
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, code looks fine now. Just one more thing for the future: Please squash your commits so that it's just a single commit. I can squash them via Github so that's no issue for now. But if you did more then just a version bump it would be more than one final commit.

> BTW, I am not familiar with GitHub review and NixOS contribution, so if anything you think I should do or read, just tell me :)

Reading https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md should give you the basics and the other stuff like `patchShebangs` are things you will get to know when you are touch more code. So no worries there. :smiley:

Reviewed-by: fpletz <fpletz@users.noreply.github.com>

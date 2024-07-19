From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.distutils: init at 0.70.0
Date: Fri, 19 Jul 2024 09:33:11 +0000
Message-ID: <328379.c2238759069@nixpkgs.nixlore.dev>
In-Reply-To: <328379@nixpkgs.nixlore.dev>
References: <328379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328379#issuecomment-2238759069
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would this same issue also be solved by fixing the issue that causes `setuptools` to [not provide `distutils` for us](https://github.com/NixOS/nixpkgs/pull/326321#discussion_r1675743173)? I would personally feel more comfortable with that as an interim solution than depending on another random third party. There’s no commit history in this repository either, and [the `distutils` licence mentioning `nntplib`](https://github.com/youknowone/python-deadlib/blob/a67a7c6338a08e9da2ffae268c3cab3be02d5f83/distutils/LICENSE) doesn’t fill me with confidence.

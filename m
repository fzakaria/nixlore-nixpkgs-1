From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apt-repo: disable tests due to network requirement
Date: Mon, 05 May 2025 17:41:22 +0000
Message-ID: <404016.c2851828016@nixpkgs.nixlore.dev>
In-Reply-To: <404016@nixpkgs.nixlore.dev>
References: <404016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404016#issuecomment-2851828016
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had a look at this due to ZHF too and I believe the tests never worked in the first place. I don't see any successful builds of this on hydra and looking at the [test file](https://github.com/brennerm/python-apt-repo/blob/master/apt_repo/test_apt_repo.py) I believe even the "passing" tests aren't actually working correctly. All of the tests seem to assume that you can connect to the internet to pull infromation from the repos.
> 
> As such, I think completely removing the `nativeBuildInputs` is a simpler fix.

@Erethon thank you. I'll disable testing completely.

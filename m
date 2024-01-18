From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update meta.description to fit the guidelines
Date: Thu, 18 Jan 2024 07:31:28 +0000
Message-ID: <280534.c1897944687@nixpkgs.nixlore.dev>
In-Reply-To: <280534@nixpkgs.nixlore.dev>
References: <280534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280534#issuecomment-1897944687
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess deleting the `longDescription` caused the rebuild?

I think so, yeah. Is there any reason for it? I think it might be because that attribute might hold non-static values like reading from upstream readme. Still, the rebuild detection should be smarter. Is there a place we can raise an issue for this? Hydra, maybe?

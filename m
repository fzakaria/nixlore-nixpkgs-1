From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gama-tui,gocovsh,golds,pkgsite,tcount}: init
Date: Sat, 23 Nov 2024 16:54:30 +0000
Message-ID: <358316.c2495539029@nixpkgs.nixlore.dev>
In-Reply-To: <358316@nixpkgs.nixlore.dev>
References: <358316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358316#issuecomment-2495539029
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I don't know the details of the nixpkgs convention. However, if there are different packages in one PR, I want to know the reason. 🙏

I didn't want to make 5 prs when these all could be reviewed together, since the commits are all are self-contained. I've read the [contributing guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) but didn't find anything which restricts each package update to a pr. But you are correct, if there was a relation between these it would be more reasonable. Also my previous similar pr was accepted https://github.com/NixOS/nixpkgs/pull/332765.

I still feel that it would be inefficient and take forever with multiple prs, but I will consider doing it separately from now on. (especially the stuck ofborg-eval)

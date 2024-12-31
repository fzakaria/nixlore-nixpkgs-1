From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Tue, 31 Dec 2024 20:29:19 +0000
Message-ID: <355847.c2566698631@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2566698631
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/actions/runs/12563383510/job/35025186249
> 
> out of memory (push to master -- subsequent count calculations will fail)

@paparodeo Perhaps we need to increase the swap size/add a swap. https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1844925984

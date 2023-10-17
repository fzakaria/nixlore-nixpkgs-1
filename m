From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deeptools interferes with jupyter lab (problem with propagated inputs?)
Date: Tue, 17 Oct 2023 07:33:48 +0000
Message-ID: <261552.c1765833728@nixpkgs.nixlore.dev>
In-Reply-To: <261552@nixpkgs.nixlore.dev>
References: <261552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261552#issuecomment-1765833728
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think your are right, I can reproduce the issue. Do you have any more pointers to what's wrong? Is it mix of different python versions used by the tools and jupyter lab? Deeptools is a fairly complex build. I can try to upgrade the tool during the next day, maybe it helps?

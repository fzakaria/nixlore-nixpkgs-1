From: "jul1u5" <jul1u5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenovo-legion: fix desktop icons
Date: Fri, 29 Dec 2023 18:23:26 +0000
Message-ID: <275948.c1872261586@nixpkgs.nixlore.dev>
In-Reply-To: <275948@nixpkgs.nixlore.dev>
References: <275948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275948#issuecomment-1872261586
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds great, I got my legion laptop recently, so I'd like to help maintain the package. 

Unfortunately, as of right now, the upstream package doesn't fully support my model (Slim 5 14"): the kernel module refuses to load. So, I can't switch between iGPU and dGPU, or control the fans, for example. I currently only use the application to toggle the battery conservation function.

As a result, I can only test the package in a very limited way (hopefully the support for my model will come soon). But if that's fine with you, then I can add myself as a maintainer.

Also, I am not a maintainer for any other package, what's the process for this? Should I just make a PR adding myself as one?

Thanks for the invitation 🙏 and happy holidays! 🎅🎇

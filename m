From: "timothyklim" <timothyklim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11.dc_535: 535.129.03
Date: Wed, 13 Dec 2023 09:32:23 +0000
Message-ID: <273876.c1853563162@nixpkgs.nixlore.dev>
In-Reply-To: <273876@nixpkgs.nixlore.dev>
References: <273876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273876#issuecomment-1853563162
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Any specific reason to use this version and not https://docs.nvidia.com/datacenter/tesla/tesla-release-notes-535-129-03/index.html ?
> 
> Yes, I'm planning to create another PR with CUDA 12.2.2: [timothyklim@444fd6f](https://github.com/timothyklim/nixpkgs/commit/444fd6f94aeca98e8b54eaff49b75f0fd81c4795) where both versions the same or I miss something?

Also, new PR will close issue https://github.com/NixOS/nixpkgs/issues/259887 . I tested it on server with 8xA100 GPUs, everything works smoothly.

From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libplacebo: 7.349.0 -> 7.351.0
Date: Sun, 01 Jun 2025 03:58:58 +0000
Message-ID: <409775.c2926444222@nixpkgs.nixlore.dev>
In-Reply-To: <409775@nixpkgs.nixlore.dev>
References: <409775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409775#issuecomment-2926444222
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to work around this by setting `gpu-api=opengl`. I had it initially set to `auto`, which I suppose picks `vulkan`, which in turn has this issue.

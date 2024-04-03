From: "jmastr" <jmastr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pulumi-resource-aws v6.28.1 (unstable)
Date: Wed, 03 Apr 2024 10:54:14 +0000
Message-ID: <300994.c2034243863@nixpkgs.nixlore.dev>
In-Reply-To: <300994@nixpkgs.nixlore.dev>
References: <300994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300994#issuecomment-2034243863
X-GitHub-Login: jmastr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ejiek Great investigation and it totally makes sense. Depending which CDN endpoint is closer (either to the physical or to the VPN location) a different file is served...

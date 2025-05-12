From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: restrict zinstall to aarch and risc-v
Date: Mon, 12 May 2025 14:47:41 +0000
Message-ID: <403067.r2833525129@nixpkgs.nixlore.dev>
In-Reply-To: <403067@nixpkgs.nixlore.dev>
References: <403067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403067#pullrequestreview-2833525129
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you expand on what the actual problem is, please?

This `kernelConf.target` is AFAIK what lib.systems gives us. And given that `linux-kernel` is currently empty, I get an error about `kernelConf.target` not existing and this doesn't get fixed here in this PR.

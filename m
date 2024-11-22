From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.beta.open: fix compatibility with linux 6.12
Date: Fri, 22 Nov 2024 20:01:05 +0000
Message-ID: <358047.c2494699212@nixpkgs.nixlore.dev>
In-Reply-To: <358047@nixpkgs.nixlore.dev>
References: <358047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358047#issuecomment-2494699212
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch also needs to be applied to `latest` and `vulkan_beta`, they are affected by the same issue. Only `production` is not affected.

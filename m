From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11: 545.29.02 -> 545.29.06
Date: Tue, 28 Nov 2023 14:30:00 +0000
Message-ID: <269262.c1829955338@nixpkgs.nixlore.dev>
In-Reply-To: <269262@nixpkgs.nixlore.dev>
References: <269262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269262#issuecomment-1829955338
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hack feels really uncomfortable to me, may we just replace `fetchFromGitHub` with `fetchurl`? `fetchFromGithub` is doing url concatenation under the hood anyway.

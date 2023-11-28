From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11: 545.29.02 -> 545.29.06
Date: Tue, 28 Nov 2023 14:25:32 +0000
Message-ID: <269262.c1829947008@nixpkgs.nixlore.dev>
In-Reply-To: <269262@nixpkgs.nixlore.dev>
References: <269262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269262#issuecomment-1829947008
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Decided to add CDN fallback for nvidia-settings and nvidia-persistenced. If the source is available on github it will prioritize that release to avoid breaking old releases.

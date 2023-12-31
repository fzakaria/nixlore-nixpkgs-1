From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix waylandSupported=false to actually disable wayland
Date: Sun, 31 Dec 2023 01:41:19 +0000
Message-ID: <277807.c1872644450@nixpkgs.nixlore.dev>
In-Reply-To: <277807@nixpkgs.nixlore.dev>
References: <277807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277807#issuecomment-1872644450
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not convinced we should support headless environments – does GTK 3 even support it? I think you would still need headless Wayland compositor/X Server/web browser for Broadway.

I think we could just revert https://github.com/NixOS/nixpkgs/commit/d756aee6f6f38fac8980627f670b8ffadb20fe53, removing the argument, always building Wayland on Linux.

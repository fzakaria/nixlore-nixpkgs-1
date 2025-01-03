From: "BachErik" <BachErik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Fri, 03 Jan 2025 15:01:04 +0000
Message-ID: <350966.c2569361598@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2569361598
X-GitHub-Login: BachErik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the [problem I had before (the one with the gray window)](https://github.com/NixOS/nixpkgs/pull/349304#issuecomment-2430010925), I can solve it by running the launcher with `__NV_PRIME_RENDER_OFFLOAD=1`. The problem this fixes is the GBM buffer and the following warning: `Disabled hardware acceleration because GTK failed to initialize GL: No available configurations for the given RGBA pixel format.`. It seems to me that tauri is generally a bit problematic, as you can see from this issue: https://github.com/tauri-apps/tauri/issues/8254.

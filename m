From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: thunderbolt dock doesn't work on kernel 6.12.34
Date: Mon, 30 Jun 2025 16:07:50 +0000
Message-ID: <420730.c3019791399@nixpkgs.nixlore.dev>
In-Reply-To: <420730@nixpkgs.nixlore.dev>
References: <420730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420730#issuecomment-3019791399
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to reproduce this bug with any kernel anymore. It seems to have disappeared when I upgraded the UEFI and ECP to the latest version, but there's nothing listed to that effect in the changelog, so it might just be a coincidence 🤷

I still experience a similar issue where the dock connects in USB 3 mode, which functionally gives the same behavior and has the same runtime "fix". This seems much less common, however, and happens with older kernels too.

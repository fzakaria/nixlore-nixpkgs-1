From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-in-initrd: systemd-makefs only added if autoFormat = yes
Date: Mon, 18 Dec 2023 18:53:34 +0000
Message-ID: <274310.c1861333129@nixpkgs.nixlore.dev>
In-Reply-To: <274310@nixpkgs.nixlore.dev>
References: <274310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274310#issuecomment-1861333129
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, but I see, you're saying we should add `makefs` in case users add the fstab option themselves and don't use the `autoFormat` NixOS option. I think that makes sense. The point of the previous comment stands though; growfs is intentionally not in stage 1.

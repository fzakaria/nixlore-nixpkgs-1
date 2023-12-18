From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-in-initrd: systemd-makefs only added if autoFormat = yes
Date: Mon, 18 Dec 2023 18:52:40 +0000
Message-ID: <274310.c1861330942@nixpkgs.nixlore.dev>
In-Reply-To: <274310@nixpkgs.nixlore.dev>
References: <274310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274310#issuecomment-1861330942
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli This is intentional: https://github.com/NixOS/nixpkgs/pull/234877

systemd-growfs is an online operation. We do it during stage 2 when `autoResize` is enabled.

From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbStorage: apply upstream
Date: Sun, 28 Jan 2024 08:18:22 +0000
Message-ID: <284334.c1913511593@nixpkgs.nixlore.dev>
In-Reply-To: <284334@nixpkgs.nixlore.dev>
References: <284334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284334#issuecomment-1913511593
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this need to be made dependent on the kernel version? I'm becoming more and more convinced this option shouldn't be enabled by default, considering it has needed repeated tweaking.

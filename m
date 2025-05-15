From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable EFI on supported platforms
Date: Thu, 15 May 2025 04:28:09 +0000
Message-ID: <406320.c2882204075@nixpkgs.nixlore.dev>
In-Reply-To: <406320@nixpkgs.nixlore.dev>
References: <406320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406320#issuecomment-2882204075
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding @K900 and @alyssais since they maintain NixOS's kconfigs. I think this makes sense to me overall though. There's no harm in having the `efivarfs` module when the kernel supports it.

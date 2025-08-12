From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: include UninstallMemAttrProtocol patch
Date: Tue, 12 Aug 2025 16:53:42 +0000
Message-ID: <420069.c3180207147@nixpkgs.nixlore.dev>
In-Reply-To: <420069@nixpkgs.nixlore.dev>
References: <420069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420069#issuecomment-3180207147
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any chance this gets merged? It shouldn't affect anything unless qemu is started with `-fw_cfg opt/org.tianocore/UninstallMemAttrProtocol,string=y`

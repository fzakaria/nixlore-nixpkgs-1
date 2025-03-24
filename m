From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Mon, 24 Mar 2025 20:50:00 +0000
Message-ID: <392841.c2749362317@nixpkgs.nixlore.dev>
In-Reply-To: <392841@nixpkgs.nixlore.dev>
References: <392841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392841#issuecomment-2749362317
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [new download URLs](https://support.broadcom.com/group/ecx/productdownloads?subfamily=VMware+Workstation+Pro) also seem to be behind authentication gates, so this will need a `requireFile`.

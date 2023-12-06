From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: nixos/kubernetes: fix k8s easyCerts with certmgr >= 2.0.1
Date: Wed, 06 Dec 2023 12:59:20 +0000
Message-ID: <272450.c1842833685@nixpkgs.nixlore.dev>
In-Reply-To: <272450@nixpkgs.nixlore.dev>
References: <272450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272450#issuecomment-1842833685
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Just for the record, I have not given this fix any serious thought yet (I'll have to re-read how the pki module actually works properly) but just did the obvious change. Don't throw this at production just yet :sweat_smile:

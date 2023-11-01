From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 530.41.03 -> 545.29.02
Date: Wed, 01 Nov 2023 13:12:47 +0000
Message-ID: <264614.c1788933054@nixpkgs.nixlore.dev>
In-Reply-To: <264614@nixpkgs.nixlore.dev>
References: <264614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264614#issuecomment-1788933054
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~There seems to be some issue with this driver on my machine, screen freezes before even getting to greetd (tuigreet).
Possibly related log: `NVRM nvAssertOkFailedNoLog: Assertion failed: Invalid data passed [NV_ERR_INVALID_DATA] (0x00000025) returned from PlatformRequestHandler failed to get target temp from SBIOS @ platform_request_handler_ctrl.c:2146`~~

Edit: the problem is unrelated to nvidia drivers, screen freezes on nouveau too (only on kernel 6.6, maybe i915 strike again?).

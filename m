From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidiaPackages.beta: 555.52.04 -> 560.28.03
Date: Thu, 29 Aug 2024 11:51:07 +0000
Message-ID: <329450.c2317426878@nixpkgs.nixlore.dev>
In-Reply-To: <329450@nixpkgs.nixlore.dev>
References: <329450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329450#issuecomment-2317426878
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, there seems to be no assertion prompting you that you need to manually set whether to use the open driver. It will fail with `` The option `hardware.nvidia.open' is used but not defined ``

I think that's enough to prompt you to set the option? Albeit the wording is some what vague.

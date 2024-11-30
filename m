From: "lifeich1" <lifeich1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.loader.raspberrypi.firmwareConfig` got deprecated without providing alternatives
Date: Sat, 30 Nov 2024 22:43:49 +0000
Message-ID: <320557.c2509436667@nixpkgs.nixlore.dev>
In-Reply-To: <320557@nixpkgs.nixlore.dev>
References: <320557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320557#issuecomment-2509436667
X-GitHub-Login: lifeich1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dry run [dtparam bin](https://github.com/raspberrypi/utils/tree/master/dtmerge) at pi may output overlay that match `dtparam=xxx`.

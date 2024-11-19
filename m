From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: revert remove usages of aliases {build,host,target}Platform
Date: Tue, 19 Nov 2024 14:17:01 +0000
Message-ID: <357173.c2485842617@nixpkgs.nixlore.dev>
In-Reply-To: <357173@nixpkgs.nixlore.dev>
References: <357173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357173#issuecomment-2485842617
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouldn't with the inherits and explicit passthroughs. If that doesn't work then we'd need to find another solution since right now it downloads the source as the host you run the script on and not the source for the specific architectures.

From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: add publish and web tests
Date: Sat, 09 Mar 2024 06:47:27 +0000
Message-ID: <294070.c1986753603@nixpkgs.nixlore.dev>
In-Reply-To: <294070@nixpkgs.nixlore.dev>
References: <294070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294070#issuecomment-1986753603
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests on sdk_9_0 passed however they failed on `dotnet_9.sdk`. Looking at the logs it seems to be something related to crossgen2: https://gist.github.com/GGG-KILLER/2d5541df5248ac5b6e19115ed9cdde79#file-source-build-9-vmr-log

I don't find this to be a dealbreaker as it's a prerelease, but it'd be nice to have it working when it goes GA

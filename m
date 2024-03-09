From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: add publish and web tests
Date: Sat, 09 Mar 2024 17:32:21 +0000
Message-ID: <294070.c1986925355@nixpkgs.nixlore.dev>
In-Reply-To: <294070@nixpkgs.nixlore.dev>
References: <294070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294070#issuecomment-1986925355
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm able to build everything properly on latest master.  Let's try:

@ofborg build dotnet-sdk_6.tests dotnet-sdk_7.tests dotnet-sdk_8.tests dotnetCorePackages.dotnet_8.tests dotnetCorePackages.dotnet_9.tests

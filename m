From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnetCorePackages.dotnet_9.vmr: 9.0.0-preview.1 -> 9.0.0-preview.2
Date: Fri, 05 Apr 2024 17:44:27 +0000
Message-ID: <301546.c2040325035@nixpkgs.nixlore.dev>
In-Reply-To: <301546@nixpkgs.nixlore.dev>
References: <301546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301546#issuecomment-2040325035
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO most of these things work better as scripted replacements than they would as patches.  e.g. using xmlstarlet to inject imports/properties.  A lot of them work across 8 and 9 whereas two patch sets would need to be maintained.

Fair enough, did not think of that.

Also, another question, what does .NET 9 use node.js for? I saw it got added as a dep and got curious

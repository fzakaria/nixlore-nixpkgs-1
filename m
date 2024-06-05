From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: Disables azure telemetry to fix installing packages due to non-ascii distro name
Date: Wed, 05 Jun 2024 21:28:35 +0000
Message-ID: <317051.c2150993249@nixpkgs.nixlore.dev>
In-Reply-To: <317051@nixpkgs.nixlore.dev>
References: <317051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317051#issuecomment-2150993249
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@purepani this doesn't seem to work with the source-built variant of .NET in the `8/` and `9/` directories, could you please check that.

Also, a fix for this has been made upstream (Azure/azure-sdk-for-net#44386), wouldn't it be better to wait for others to update with the version with the fix instead of doing this globally? Or using it in each individual package instead of a widespread change like this.

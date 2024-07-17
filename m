From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Wed, 17 Jul 2024 20:21:27 +0000
Message-ID: <327651.c2234204998@nixpkgs.nixlore.dev>
In-Reply-To: <327651@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#issuecomment-2234204998
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we could get away with putting in a .nupkg with just the .nuspec inside. It needs testing though.

It does seem to work with an uncompressed zip containing only the nuspec.  Something like that would be safe to put in outputs.

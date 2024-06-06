From: "apekros" <apekros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: init at `8.4.240320`
Date: Thu, 06 Jun 2024 07:23:53 +0000
Message-ID: <299777.c2151582235@nixpkgs.nixlore.dev>
In-Reply-To: <299777@nixpkgs.nixlore.dev>
References: <299777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299777#issuecomment-2151582235
X-GitHub-Login: apekros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @msanft Do you have a similar setup for IDA Pro? I've been trying to adopt this for that installer but Lumina/PDBs don't work as it cannot find libcurl.so / libcrypto.so, even with openssl/curl as runtime dependencies
> 
> 
> 
> I don't unfortunately. Maybe Lumina gets started as a separate process / from another binary, causing it not to get the PATH right? If I had to debug such an issue, I'd start the affected program with `LD_DEBUG=libs` to see where it tries to load libraries from.

I've gotten it temporarily working with steam-run barring some CA cert issue when trying to pull pdbs from Microsoft, will debug with that too thank you :)

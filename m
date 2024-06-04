From: "erri120" <erri120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Tue, 04 Jun 2024 11:37:27 +0000
Message-ID: <270372.c2147312236@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2147312236
X-GitHub-Login: erri120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Since you're building from source, you should also set `INSTALLATION_METHOD_PACKAGE_MANAGER`. We have an integrated updater that will notify the user about a new version. If you set this compile constant, we will tell the user to update using their package manager.
> 
> [I can't find it in the code](https://github.com/search?q=repo%3ANexus-Mods%2FNexusMods.App%20INSTALLATION_METHOD_PACKAGE_MANAGER&type=code). Did you mean one of [these](https://github.com/search?q=repo%3ANexus-Mods%2FNexusMods.App%20INSTALLATION_METHOD_&type=code), or is it a coming feature? If it's the latter I'd rather put it on the to do list for later versions.

It's in this PR: https://github.com/Nexus-Mods/NexusMods.App/pull/1530

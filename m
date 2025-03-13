From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `steam`: Steam doesn't work with gamemode
Date: Thu, 13 Mar 2025 00:43:16 +0000
Message-ID: <389142.c2719454950@nixpkgs.nixlore.dev>
In-Reply-To: <389142@nixpkgs.nixlore.dev>
References: <389142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389142#issuecomment-2719454950
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam needs to run in its own FHS env which is why Gamemode needs to be explicitly added to the steam environment like you've found. I'm not sure this should be done by default since its not really a required package for steam though.

But we could have an option for `programs.steam.gamemode.enable` which adds gamemode to `extraPkgs`? Could make it more obvious to users even though its functionally the same

Maintainers' thoughts? @Atemu @K900 @mkg20001 thoughts?

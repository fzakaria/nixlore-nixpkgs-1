From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celestegame: init at 1.4.0.0{,+everest.5806}
Date: Sat, 10 May 2025 01:36:41 +0000
Message-ID: <371078.c2868207151@nixpkgs.nixlore.dev>
In-Reply-To: <371078@nixpkgs.nixlore.dev>
References: <371078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371078#issuecomment-2868207151
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed to my fork an [upgrade commit](https://github.com/rhelmot/nixpkgs/tree/celeste) which bumps to the current everest beta. Your everest patches have made it into there along with the .net8 upgrade, so we don't have to depend on the EoL dotnet7 anymore. Feel free to take my commit!

I also volunteer to put together a nixos module for celeste+everest+olympus as soon as this and the olympus PR land :)

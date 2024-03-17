From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] proton-ge-bin: init at 9-1, nixos/steam: use steamcompattool output for extraCompatPackages
Date: Sun, 17 Mar 2024 21:10:10 +0000
Message-ID: <296009.c2002618083@nixpkgs.nixlore.dev>
In-Reply-To: <296009@nixpkgs.nixlore.dev>
References: <296009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296009#issuecomment-2002618083
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes are in nixos-unstable and you'd get an error if you tried to set this without the change. Make sure you're using the programs.steam setting an not getting steam from elsewhere (systemPackages or home-manager).

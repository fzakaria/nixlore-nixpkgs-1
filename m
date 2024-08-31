From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing user service doesn't inherit system options
Date: Sat, 31 Aug 2024 13:59:39 +0000
Message-ID: <338480.c2322905560@nixpkgs.nixlore.dev>
In-Reply-To: <338480@nixpkgs.nixlore.dev>
References: <338480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338480#issuecomment-2322905560
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah we probably will eventually want a more "portable" services framework but for now we're sticking to configuring system services primarily. Not just for syncthing, but just about any NixOS module really.

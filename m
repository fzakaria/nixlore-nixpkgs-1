From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcpo: init at 0.0.18
Date: Fri, 01 Aug 2025 11:04:54 +0000
Message-ID: <410836.c3144185465@nixpkgs.nixlore.dev>
In-Reply-To: <410836@nixpkgs.nixlore.dev>
References: <410836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410836#issuecomment-3144185465
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following that up with I've updated this to 0.0.17 in my overlay which can be seen [here](https://github.com/DaRacci/nix-config/blob/4ac7faf90f53d1881e26f6523dcd54e5075b15d3/overlays/default.nix#L74-L83), note that this would depend on #429113 for mcp 1.12.2.

Initial testing indicates that it works and i haven't had any issues yet

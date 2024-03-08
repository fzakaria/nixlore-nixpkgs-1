From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mission Center does not show GPU stats on AMD GPU
Date: Fri, 08 Mar 2024 19:41:00 +0000
Message-ID: <294143.c1986306303@nixpkgs.nixlore.dev>
In-Reply-To: <294143@nixpkgs.nixlore.dev>
References: <294143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294143#issuecomment-1986306303
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a graphics card but I would guess you used a different nixpkgs checkout than the system closure to run the mission-center (e.g. with nix-shell or nix run)? Therefore, the mesa version to which this package is linked does not match the version in your system.

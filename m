From: "david9991" <david9991@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `virt-manager` cannot save preference since nixpkgs-23.11-darwin on macOS
Date: Wed, 27 Mar 2024 03:09:20 +0000
Message-ID: <294640.c2021843151@nixpkgs.nixlore.dev>
In-Reply-To: <294640@nixpkgs.nixlore.dev>
References: <294640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294640#issuecomment-2021843151
X-GitHub-Login: david9991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here. And `GSETTINGS_BACKEND=keyfile` saved my day.

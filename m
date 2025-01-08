From: "urioTV" <urioTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Envision is missing packages
Date: Wed, 08 Jan 2025 23:47:14 +0000
Message-ID: <358664.c2578892687@nixpkgs.nixlore.dev>
In-Reply-To: <358664@nixpkgs.nixlore.dev>
References: <358664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358664#issuecomment-2578892687
X-GitHub-Login: urioTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now there is an issue with missing libnotify dependency. However it does not appear in pop-up window but in failed build logs. 
That problem also appears in other distros but there you just install libnotify. In Nix land it should be added to package.

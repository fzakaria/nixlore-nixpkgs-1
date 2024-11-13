From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Wed, 13 Nov 2024 21:17:15 +0000
Message-ID: <350777.c2474802854@nixpkgs.nixlore.dev>
In-Reply-To: <350777@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#issuecomment-2474802854
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I never felt comfortable with chucking the GUI into nixpkgs given it's proprietary, hard to patch, and dependent on webkitgtk (so it's built against a fixed version of it most likely and shipped). It seems like a huge maintenance cost. Even packages like protonmail-bridge strip their GUI components in nixpkgs.

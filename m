From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: move General.UseDefaultInterface to DriverQuirks.DefaultInterface
Date: Fri, 09 May 2025 04:07:29 +0000
Message-ID: <397001.c2865030929@nixpkgs.nixlore.dev>
In-Reply-To: <397001@nixpkgs.nixlore.dev>
References: <397001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397001#issuecomment-2865030929
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My only concern: is it worth informing users who manually touch this option in `settings`, to migrate? A warning *may* be a good idea, since who knows how the driver behaves if both options are set to conflicting values.

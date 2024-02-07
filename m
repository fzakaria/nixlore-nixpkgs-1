From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appliance-repart-image: use UKI in docs
Date: Wed, 07 Feb 2024 07:09:46 +0000
Message-ID: <286717.c1931413964@nixpkgs.nixlore.dev>
In-Reply-To: <286717@nixpkgs.nixlore.dev>
References: <286717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286717#issuecomment-1931413964
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! We should leave out the bits about SecureBoot support and removing the bootloader. I'd accept this if it basically just adds the UKI (but keeps systemd-boot).

Thanks, with not having #286691, this wouldn't make much sense. I agree that we should still have a UKI here though.

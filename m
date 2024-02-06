From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appliance-repart-image: use UKI in docs
Date: Tue, 06 Feb 2024 21:32:18 +0000
Message-ID: <286717.r1866357641@nixpkgs.nixlore.dev>
In-Reply-To: <286717@nixpkgs.nixlore.dev>
References: <286717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286717#pullrequestreview-1866357641
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks! We should leave out the bits about SecureBoot support and removing the bootloader. I'd accept this if it basically just adds the UKI (but keeps systemd-boot).

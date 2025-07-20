From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: stuck in "Preparing Preview" when opening the print dialog
Date: Sun, 20 Jul 2025 14:43:46 +0000
Message-ID: <272907.c3094578113@nixpkgs.nixlore.dev>
In-Reply-To: <272907@nixpkgs.nixlore.dev>
References: <272907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272907#issuecomment-3094578113
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this issue, and stopping `cups` and `cups.socket` immediately fixed it. I don't see anything unusual in the service logs. I have snapshots of `/var/lib/cups` and `/var/spool/cups` if anyone has ideas on how to debug this.

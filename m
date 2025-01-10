From: "teekuningas" <teekuningas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Battery drains quickly in s2idle sleep mode
Date: Fri, 10 Jan 2025 08:27:26 +0000
Message-ID: <299464.c2582044547@nixpkgs.nixlore.dev>
In-Reply-To: <299464@nixpkgs.nixlore.dev>
References: <299464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299464#issuecomment-2582044547
X-GitHub-Login: teekuningas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try switching from RAID mode to AHCI mode in the BIOS. For some Dell laptops, like my Precision 5490, this change seems to prevent battery drain while in sleep mode. It helped me reduce the discharge rate from 3W to 0.5W in s2idle, so there was no need to force the deep mode.

For reference, see: https://bugzilla.kernel.org/show_bug.cgi?id=211879.

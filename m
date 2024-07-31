From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical freeze on boot
Date: Wed, 31 Jul 2024 22:08:11 +0000
Message-ID: <328972.c2261541706@nixpkgs.nixlore.dev>
In-Reply-To: <328972@nixpkgs.nixlore.dev>
References: <328972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328972#issuecomment-2261541706
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also encountered some issues with my display after https://github.com/NixOS/nixpkgs/pull/324921 was merged.

Every time I booted into my computer, right before the login screen was supposed to appear my screen would turn black with a message in the middle saying "Not Optimum Mode, Recommended Mode 3840x2160 60Hz" (this is a Samsung monitor).

I could work around this issue by changing my display to HDMI2 and back to HDMI1, which would fix the issue.

The config workaround mentioned above works for me, thanks for sharing it

Not sure how much this helps, just wanted to share another instance where this option fails.

(Something of note might be that my hardware has some ACPI issues, since I have to use the `libata.noacpi=1` kernel parameter to get rid of some errors. I've heard that ACPI may be related to the "Not optimum mode" message, but it hasn't appeared before the PR mentioned above. (I've tried getting rid of the kernel param, but it didn't help))

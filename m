From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-bin: do an unattended instead of a scripted install
Date: Thu, 31 Oct 2024 14:27:15 +0000
Message-ID: <352609.c2450022371@nixpkgs.nixlore.dev>
In-Reply-To: <352609@nixpkgs.nixlore.dev>
References: <352609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352609#issuecomment-2450022371
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. We would like to stop using Open Watcom in this package as it has a flaky QEMU‐based build and a problematic licence. Will this work together with https://github.com/NixOS/nixpkgs/pull/352610 to use the pre‐generated assembly sources or will they need work to combine?

Edit: Sorry, I misread this PR as applying to the VirtualBox package… These changes LGTM.

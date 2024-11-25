From: "Lassebq" <Lassebq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphics glitches in electron apps
Date: Mon, 25 Nov 2024 16:41:49 +0000
Message-ID: <332512.c2498517363@nixpkgs.nixlore.dev>
In-Reply-To: <332512@nixpkgs.nixlore.dev>
References: <332512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332512#issuecomment-2498517363
X-GitHub-Login: Lassebq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming this is a desktop, this seems to be related to the second GPU being intel. In my case disabling intel iGPU from BIOS made the problem go away.

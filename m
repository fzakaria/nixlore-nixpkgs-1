From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nh-clean: takes 1m on boot
Date: Mon, 28 Apr 2025 00:33:29 +0000
Message-ID: <402401.c2833731435@nixpkgs.nixlore.dev>
In-Reply-To: <402401@nixpkgs.nixlore.dev>
References: <402401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402401#issuecomment-2833731435
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The timer is persistent, so if it has been more than your clean interval (`programs.nh.clean.dates`) or it has passed (if it's a calendar event) then it will run on boot.

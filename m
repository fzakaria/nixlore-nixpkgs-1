From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ryujinx has been removed. Need to decide next steps.
Date: Tue, 01 Oct 2024 19:52:21 +0000
Message-ID: <345758.c2386925758@nixpkgs.nixlore.dev>
In-Reply-To: <345758@nixpkgs.nixlore.dev>
References: <345758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345758#issuecomment-2386925758
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll follow the fork situation. There were some active devs other than gdkchan and it's possible some of them work on a maintained fork, though a few have posted in the ryujinx discord guild that they will not be continuing to work on switch stuff.

The source code for 1.1.1401 is still in the nix substituter so building after an stdenv or c# change should not be a problem.

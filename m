From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoppscotch-community-edition: init at 2024.3.3, add nixos module
Date: Sat, 07 Sep 2024 08:36:14 +0000
Message-ID: <317162.c2335119152@nixpkgs.nixlore.dev>
In-Reply-To: <317162@nixpkgs.nixlore.dev>
References: <317162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317162#issuecomment-2335119152
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting back on packaging this, but have hit some roadblocks. I've commented out most of my main build attempts for anyone to refer, but I'll get back to this once I've heard back from the upstream developers.

EDIT: Upstream developers have confirmed that Hoppscotch is very coupled with Docker making non-Docker builds harder. I could use try using dockerTools to approach this build but I'd rather not. I'll try to hack on this again when I have the time or when the devs give me info on non-Docker builds, whichever happens first.

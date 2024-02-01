From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acpid's ac-power handler not executing scripts/commands on changes to the charging state
Date: Thu, 01 Feb 2024 16:52:07 +0000
Message-ID: <284168.c1921769432@nixpkgs.nixlore.dev>
In-Reply-To: <284168@nixpkgs.nixlore.dev>
References: <284168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284168#issuecomment-1921769432
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, sorry to open this again, but I updated my flake.lock file and rebuilt my system again. Still the scripts for the acpid's acEventsCommands are not being executed. Am I missing something?

The revert has not landed yet: https://nixpk.gs/pr-tracker.html?pr=285100

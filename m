From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lib: fix restart/reloadTriggers when passing paths
Date: Wed, 27 Mar 2024 04:29:01 +0000
Message-ID: <298983.c2021905511@nixpkgs.nixlore.dev>
In-Reply-To: <298983@nixpkgs.nixlore.dev>
References: <298983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298983#issuecomment-2021905511
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO `concatStringsSep " " config.restartTriggers` would be sufficient. I wouldn't worry about integers or nested lists in `restartTriggers`.

But I'm not the maintainer for that subsystem or anything; this is just a random opinion. @NixOS/systemd should perhaps weigh in.

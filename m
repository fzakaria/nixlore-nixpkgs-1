From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bazarr: set systemd config KillSignal to SIGINT to fix timeout
Date: Mon, 21 Oct 2024 09:11:18 +0000
Message-ID: <334675.r2381411379@nixpkgs.nixlore.dev>
In-Reply-To: <334675@nixpkgs.nixlore.dev>
References: <334675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334675#pullrequestreview-2381411379
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Killing with SIGINT causes the process to exit with code `156`. I *think* you need to add it to `SuccessExitStatus=`

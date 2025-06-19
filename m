From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: Allow UsePAM being null
Date: Thu, 19 Jun 2025 14:03:41 +0000
Message-ID: <417055.r2943165438@nixpkgs.nixlore.dev>
In-Reply-To: <417055@nixpkgs.nixlore.dev>
References: <417055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417055#pullrequestreview-2943165438
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It would be nice to avoid future regressions. Consider adding a test for this case to our OpenSSH tests. We already have one for UsePAM=false: https://github.com/NixOS/nixpkgs/blob/39b8914c448032e51c8447d3b3f25cbc183053eb/nixos/tests/openssh.nix#L210-L225

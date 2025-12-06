From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: Allow UsePAM being null
Date: Sat, 06 Dec 2025 19:46:30 +0000
Message-ID: <417055.c3621054282@nixpkgs.nixlore.dev>
In-Reply-To: <417055@nixpkgs.nixlore.dev>
References: <417055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417055#issuecomment-3621054282
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomfitzhenry

Thanks for checking! I changed the NixOS tests to add a copy of the openssh-no-pam test, but with `UsePAM = null`. I also added a check that fails if the `Unsupported option UsePAM` line is logged by sshd.
This leads to some duplication (between no-pam and null-pam tests), so I'm open to hear additional feedback to avoid this or other improvements.

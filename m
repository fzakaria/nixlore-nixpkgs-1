From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Fri, 29 Mar 2024 23:47:46 +0000
Message-ID: <300028.c2027826833@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027826833
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like security issues like this should be put into unstable quicker is there not a process for this?

You can follow the discussion on the [NixOS Discourse](https://discourse.nixos.org/t/cve-2024-3094-malicious-code-in-xz-5-6-0-and-5-6-1-tarballs/42405/5).

> [...]  am running a infected version seemingly [...]

It appears to be not in an exploitable fashion for NixOS, due to built-time checks that specifically targeted deb/rpm systems. We'll have to wait for the first analysis of all the commits that were made since the malicious actor joined the xz project.

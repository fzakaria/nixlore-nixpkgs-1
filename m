From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-automounts: might cause orphaned mount units -> inhibiting switch generations
Date: Tue, 10 Feb 2026 02:23:25 +0000
Message-ID: <398523.c3874952693@nixpkgs.nixlore.dev>
In-Reply-To: <398523@nixpkgs.nixlore.dev>
References: <398523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398523#issuecomment-3874952693
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried a number of configurations and cannot reproduce any of this. I tried using a network file system like sshfs as both a mount and an automount, including manually stopping the systemd units before switching configuration. Here's a nixos test with various attempts to trigger the issue, but it succeeds: https://gist.github.com/ElvishJerricco/6d03412b8726ece460947a19c10f82ec

I think we need more detail from anyone having the problem.

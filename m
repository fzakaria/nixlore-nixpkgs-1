From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a system service for ssh-tpm-agent
Date: Tue, 19 Nov 2024 13:31:30 +0000
Message-ID: <353096.c2485723531@nixpkgs.nixlore.dev>
In-Reply-To: <353096@nixpkgs.nixlore.dev>
References: <353096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353096#issuecomment-2485723531
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @arunoruto !

This looks pretty cool, I'd be interested in reviewing a PR for a NixOS module for ssh-tpm-agent.

Some thoughts:
- It would be great to focus on one use case first, maybe first the common usecase where a user wants to use it as an ssh-agent for signing and logging in via ssh similar to `programs.ssh.startAgent`
- Consider that `ssh-tpm-agent` has a pretty cool agent proxy feature, I'm not quite sure how to combine that with other agents like seahorse, ssh-agent and gnupg.

From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport #277620] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Mon, 08 Jan 2024 17:32:56 +0000
Message-ID: <279641.c1881532901@nixpkgs.nixlore.dev>
In-Reply-To: <279641@nixpkgs.nixlore.dev>
References: <279641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279641#issuecomment-1881532901
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

P.S. In 23.11, `sudo-rs.nix` also had the unused `enableSSHAgentAuth` let-binding, so I removed it as well.
The intent is that it's clearer nothing is using the option's old name.

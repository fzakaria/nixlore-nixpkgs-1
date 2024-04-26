From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Use secure default for `sshAgentAuth.authorizedKeysFiles`
Date: Fri, 26 Apr 2024 15:30:11 +0000
Message-ID: <277626.c2079620336@nixpkgs.nixlore.dev>
In-Reply-To: <277626@nixpkgs.nixlore.dev>
References: <277626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277626#issuecomment-2079620336
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When this is released, are there any safeguards (edit: other than a warning explaining the change in abstract) to prevent a system admin from accidentally locking themselves out through misunderstanding the implications?  Is there any way to make it crystal clear exactly which authorized keys will be affected on a system?

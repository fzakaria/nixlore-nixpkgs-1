From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Fri, 29 Dec 2023 22:31:43 +0000
Message-ID: <277620.c1872373165@nixpkgs.nixlore.dev>
In-Reply-To: <277620@nixpkgs.nixlore.dev>
References: <277620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277620#issuecomment-1872373165
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be backported: as things stand, ~~it is *impossible* to use `pam_ssh_agent_auth` in a secure configuration under NixOS 23.11, and~~ there is *no indication* for users that they are using is in an insecure way.

P.S. I forgot to mention at the time, but a comment on the o.g. issue provides [a workaround](https://github.com/NixOS/nixpkgs/issues/31611#issuecomment-1859829411), albeit a non-obvious one.

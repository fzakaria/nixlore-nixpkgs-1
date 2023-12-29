From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Use secure default for `sshAgentAuth.authorizedKeysFiles`
Date: Fri, 29 Dec 2023 23:54:03 +0000
Message-ID: <277626.c1872394951@nixpkgs.nixlore.dev>
In-Reply-To: <277626@nixpkgs.nixlore.dev>
References: <277626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277626#issuecomment-1872394951
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we also use `config.services.openssh.authorizedKeysFiles`?

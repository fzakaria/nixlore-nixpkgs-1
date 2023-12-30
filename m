From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Use secure default for `sshAgentAuth.authorizedKeysFiles`
Date: Sat, 30 Dec 2023 22:02:37 +0000
Message-ID: <277626.c1872614720@nixpkgs.nixlore.dev>
In-Reply-To: <277626@nixpkgs.nixlore.dev>
References: <277626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277626#issuecomment-1872614720
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. Are you planning to merge this for unstable only?

I guess?  That would be a breaking change for users of the 23.11 branch, in principle, and I expect the previous PR's warning to trigger on the vast majority of insecure configurations.

From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add pam_rssh support
Date: Mon, 26 Aug 2024 09:37:53 +0000
Message-ID: <336609.c2309783774@nixpkgs.nixlore.dev>
In-Reply-To: <336609@nixpkgs.nixlore.dev>
References: <336609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336609#issuecomment-2309783774
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `pam_rssh` unfortunately cannot be used as a drop‐in replacement for `pam_ssh_agent_auth` as it does not support pattern expansion in path names.
> 
> FYI, `pam_rssh` [supports PAM item expansion](https://github.com/z4yx/pam_rssh/commit/347fa76a3394d04fc501b271f465c75373e52dc1) in `v1.2.0-rc1`. But I think it's a good idea to use a new set of options rather than using `rssh` as a drop-in.

Thanks! I think I’ll update the package to the release candidate and amend the module accordingly.

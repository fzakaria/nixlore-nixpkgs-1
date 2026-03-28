From: "KiyoNetcat" <KiyoNetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam: Ability to enable systemd_loadkey
Date: Sat, 28 Mar 2026 03:32:02 +0000
Message-ID: <417965.c4146591979@nixpkgs.nixlore.dev>
In-Reply-To: <417965@nixpkgs.nixlore.dev>
References: <417965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417965#issuecomment-4146591979
X-GitHub-Login: KiyoNetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@KiyoNetcat](https://github.com/KiyoNetcat) You need `systemd.services.plasmalogin.serviceConfig.KeyringMode = "inherit";` instead of `systemd.services.display-manager`, since plasmalogin is packaged slightly differently than SDDM.

thx! that ended up solving the issue for me (once i re-added `auth include plasmalogin` as well)!

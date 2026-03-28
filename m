From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam: Ability to enable systemd_loadkey
Date: Sat, 28 Mar 2026 02:35:28 +0000
Message-ID: <417965.c4146429667@nixpkgs.nixlore.dev>
In-Reply-To: <417965@nixpkgs.nixlore.dev>
References: <417965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417965#issuecomment-4146429667
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KiyoNetcat You need `systemd.services.plasmalogin.serviceConfig.KeyringMode = "inherit";` instead of `systemd.services.display-manager`, since plasmalogin is packaged slightly differently than SDDM.

From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcr-ssh-agent: SSH_AUTH_SOCK not set and service not started automatically
Date: Thu, 26 Jun 2025 10:55:04 +0000
Message-ID: <420193.c3008067598@nixpkgs.nixlore.dev>
In-Reply-To: <420193@nixpkgs.nixlore.dev>
References: <420193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420193#issuecomment-3008067598
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gcr-ssh-agent requires your session to be started by systemd, as it uses systemd's environment mechanism to set SSH_AUTH_SOCK (we couldn't use `/etc/profile` because that would set it for the system itself instead of auto-starting it for your user). I should have documented that better when I made the PR. You could use uwsm with Hyprland, which is also [recommended upstream](https://wiki.hypr.land/Useful-Utilities/Systemd-start/).

Oh, that makes sense. I'll try to start it with uwsm and report back/edit this response accordingly.

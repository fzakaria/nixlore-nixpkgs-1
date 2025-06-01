From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sun, 01 Jun 2025 20:54:00 +0000
Message-ID: <379731.c2927887987@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2927887987
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as it uses openssh's native agent and is not related to `gnome-keyring` in any way

Sorry for not investigating that myself. 

> what happens if one were to enable both `gcr-ssh-agent.enable` and `ssh.startAgent` at the same time? This will surely lead to conflicts

We can add assertions for that.

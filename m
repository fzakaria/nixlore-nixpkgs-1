From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 20:40:54 +0000
Message-ID: <379731.r2889871363@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#pullrequestreview-2889871363
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay looks like pinetry is not working with this agent. And that's why I was not getting GUI pop-ups. Also this needs gpg integration.

@neiza1 you can take a look how gpg-agent module implements it for example. See also https://wiki.archlinux.org/title/GNOME/Keyring#GnuPG_integration

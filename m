From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Make gnome-keyring PAM module components configurable
Date: Fri, 09 Feb 2024 15:19:52 +0000
Message-ID: <284173.c1936116335@nixpkgs.nixlore.dev>
In-Reply-To: <284173@nixpkgs.nixlore.dev>
References: <284173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284173#issuecomment-1936116335
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tested this and it works? I tried to test it by importing the pam module in my config and overriding gnome-keyring but that did not fix the issue. It's entirely possible that I didn't do it properly though. If I override gnome-keyring to completely disable the ssh-agent as described in https://discourse.nixos.org/t/disable-ssh-agent-from-gnome-keyring-on-gnome/28176/5, then it works for me. But I need to have this configurable as I want the gnome-keyring ssh-agent on one machine but not on another. If you say it works for you, then I will attempt to test this by using this branch of Nixpkgs directly.

From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: make gdm-password pam config in line with upstream
Date: Mon, 29 Jul 2024 14:11:22 +0000
Message-ID: <330721.c2256055699@nixpkgs.nixlore.dev>
In-Reply-To: <330721@nixpkgs.nixlore.dev>
References: <330721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330721#issuecomment-2256055699
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not work sadly on my system with GDM + Hyprland :) I still get the prompt to enter my password to open the keyring even after a successful login.

Using this PR fixes that bug.

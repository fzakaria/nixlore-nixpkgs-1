From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall configuration within a network namespace
Date: Fri, 11 Dec 2026 23:07:13 +0000
Message-ID: <372414.c7638144305@nixpkgs.nixlore.dev>
In-Reply-To: <372414@nixpkgs.nixlore.dev>
References: <372414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372414#issuecomment-7638144305
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone opened a pull request for a module to manage netns with scripted networking, but it hasn't been merged yet.
https://github.com/NixOS/nixpkgs/pull/475480
I've documented my workaround (applying the firewall rules in multiple network namespaces) in the wiki:
https://wiki.nixos.org/wiki/IfState#Firewall_for_netns

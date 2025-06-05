From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 7.1.8 -> 7.1.10
Date: Thu, 05 Jun 2025 11:14:15 +0000
Message-ID: <414106.c2943775526@nixpkgs.nixlore.dev>
In-Reply-To: <414106@nixpkgs.nixlore.dev>
References: <414106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414106#issuecomment-2943775526
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting an error when trying to launch a VM. I'm running with `virtualisation.virtualbox.enableKvm = false;` (the default). Any clue on what's going on here?

This seems like the virtualbox kernel modules are not loaded. Did you reboot after activating `virtualisation.virtualbox.host.enable` ?

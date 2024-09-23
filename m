From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moq-relay: init at v0.6.2
Date: Mon, 23 Sep 2024 20:46:38 +0000
Message-ID: <342442.c2369350317@nixpkgs.nixlore.dev>
In-Reply-To: <342442@nixpkgs.nixlore.dev>
References: <342442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342442#issuecomment-2369350317
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Are there any services I should look at for hardening examples?
> 
> Just grep for "hardening" in `nixos/`. Also see https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html.

Added some new hardening and cleaned up users/groups similar to other server modules in nixos.

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System service packages should not depend on `systemd` on non-NixOS Linux platforms
Date: Mon, 29 Jul 2024 15:02:40 +0000
Message-ID: <330821.c2256185733@nixpkgs.nixlore.dev>
In-Reply-To: <330821@nixpkgs.nixlore.dev>
References: <330821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330821#issuecomment-2256185733
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. I almost certainly want to the OS-managed systemd to run these services, not the version in Nix

A systemd service simply existing in a package will do absolutely nothing.

> 2\. on systems such as Void (currently my preferred Linux distribution) which eschew systemd for more lightweight solutions making it more practical to use them in containers etc., I don’t want systemd at all.

Similarly, `systemd` existing in the nix store as a dependency will not change your init system.

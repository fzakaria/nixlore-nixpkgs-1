From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ntpd: No auto-restart of ntpd daemon
Date: Wed, 04 Jun 2025 20:53:39 +0000
Message-ID: <413939.c2941426745@nixpkgs.nixlore.dev>
In-Reply-To: <413939@nixpkgs.nixlore.dev>
References: <413939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413939#issuecomment-2941426745
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice is the maintainer; I just fixed up the nix meta option, which was placed inside of config, which was wrong.

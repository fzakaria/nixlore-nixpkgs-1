From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 5: should not set `services.xserver.displayManager.defaultSession`
Date: Fri, 21 Jun 2024 05:24:48 +0000
Message-ID: <291501.c2182024013@nixpkgs.nixlore.dev>
In-Reply-To: <291501@nixpkgs.nixlore.dev>
References: <291501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291501#issuecomment-2182024013
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What Plasma and Pantheon are doing is not what the option is for – it is meant to select the specified session in session chooser (and by extension auto-login), since by default, DMs will typically pre-select the last used.

Yes, the option name is a bit confusing.

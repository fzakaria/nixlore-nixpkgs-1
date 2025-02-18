From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdepackages.kate: missing icons on non-kde / gnome
Date: Tue, 18 Feb 2025 18:34:50 +0000
Message-ID: <383116.c2666567515@nixpkgs.nixlore.dev>
In-Reply-To: <383116@nixpkgs.nixlore.dev>
References: <383116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383116#issuecomment-2666567515
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A weird thing kiconthemes has no dependency on breeze-icons(...)

`nix repl` tells me its a propagatedBuildInput of `kiconthemes`

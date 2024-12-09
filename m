From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to connect to gpclient on nixos unstable
Date: Mon, 09 Dec 2024 01:32:42 +0000
Message-ID: <363340.c2526598026@nixpkgs.nixlore.dev>
In-Reply-To: <363340@nixpkgs.nixlore.dev>
References: <363340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363340#issuecomment-2526598026
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. We didn't package the GUI for a couple of reasons. Would you mind letting me know if following the example usage of the README for the CLI works for you?

> sudo -E gpclient connect --browser default "portal"

Where you would replace "portal", with your VPN portal URL.

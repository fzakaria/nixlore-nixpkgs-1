From: "cherusk" <cherusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.11 - XMIND not starting - cannot load SWT library
Date: Thu, 09 Jan 2025 10:29:14 +0000
Message-ID: <372332.c2579749522@nixpkgs.nixlore.dev>
In-Reply-To: <372332@nixpkgs.nixlore.dev>
References: <372332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372332#issuecomment-2579749522
X-GitHub-Login: cherusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought it could be because of the removal of GTK_USE_PORTAL env variable from 24.05 to 24.11


`
xdg.portal.gtkUsePortal has been removed, as it had been deprecated for over 2 years. Using the GTK_USE_PORTAL environment variable in this manner is not intended nor encouraged by the GTK developers, but can still be done manually via environment.sessionVariables.`

Yet adding it to **environment.sessionVariables.GTK_USE_PORTAL = "1";**
did not help.

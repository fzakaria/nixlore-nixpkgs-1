From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-6.2.3.2056: Schedule shows no events
Date: Mon, 05 Jan 2026 23:25:18 +0000
Message-ID: <347874.c3712451419@nixpkgs.nixlore.dev>
In-Reply-To: <347874@nixpkgs.nixlore.dev>
References: <347874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347874#issuecomment-3712451419
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked at `strace` logs for both the Nixpkgs FHS wrapped and flatpak version and can see nothing obvious - there's no execution errors or missing dependencies.

Only difference I found was that flatpak uses its own DNS config, but it can't be DNS... right?

Unfortunately the flatpak version doesn't seem to play nice with SSO so I can't really use it, though maybe I've not got the XDG portal setup correctly.

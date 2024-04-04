From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Thu, 04 Apr 2024 22:11:23 +0000
Message-ID: <298757.c2038335421@nixpkgs.nixlore.dev>
In-Reply-To: <298757@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#issuecomment-2038335421
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I completely understand your concerns and I think your suggestion is a fine one, keep the package as it is. Perhaps you could add a comment above the `src` block? I would recommend against labeling it as broken, since it technically isn't. Additionally, I have created issue #301654 to keep track of this package.

Thanks for creating the issue ticket.

Sure, I just added comment above the `src` block to indicate that upstream has been moved.

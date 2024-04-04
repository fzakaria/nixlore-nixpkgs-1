From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Thu, 04 Apr 2024 21:05:16 +0000
Message-ID: <298757.c2038218735@nixpkgs.nixlore.dev>
In-Reply-To: <298757@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#issuecomment-2038218735
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @oxzi 
Thank you very much for the review :)

I've corrected the incorrect licenses on the 3 packages.

For the `check_wmi_plus` plugin, since the Git repository is no longer updated and it's no longer possible to diff easily between 2 versions, I'm not very confident about updating this plugin (update, "audit" upstream code & test the package) based on a tar.gz file hosted on a rather obscure Wordpress site, on my side unfortunately.

I suggest that we update this plugin in another PR instead.
What do you think?

From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Thu, 04 Apr 2024 21:20:19 +0000
Message-ID: <298757.c2038246637@nixpkgs.nixlore.dev>
In-Reply-To: <298757@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#issuecomment-2038246637
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your fast reply!

> I've corrected the incorrect licenses on the 3 packages.

Merci.

> For the `check_wmi_plus` plugin, since the Git repository is no longer updated and it's no longer possible to diff easily between 2 versions, I'm not very confident about updating this plugin (update, audit upstream code & test the package) based on a tar.gz file hosted on a rather obscure Wordpress site, on my side unfortunately.
> 
> I suggest that we update this plugin in another PR instead. What do you think?

I completely understand your concerns and I think your suggestion is a fine one, keep the package as it is. Perhaps you could add a comment above the `src` block? I would recommend against labeling it as broken, since it technically isn't. Additionally, I have created issue #301654 to keep track of this package.

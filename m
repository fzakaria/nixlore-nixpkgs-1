From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tldextract: 5.0.1 -> 5.1.0
Date: Mon, 06 Nov 2023 13:43:42 +0000
Message-ID: <265809.c1794857463@nixpkgs.nixlore.dev>
In-Reply-To: <265809@nixpkgs.nixlore.dev>
References: <265809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265809#issuecomment-1794857463
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265809` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.warcio
- python310Packages.warcio.dist
- python311Packages.warcio
- python311Packages.warcio.dist

  68 packages built:

- certbot-full
- cloudhunter
- corsair (python311Packages.corsair-scan)
- corsair.dist (python311Packages.corsair-scan.dist)
- ghauri
- ghauri.dist
- ioccheck
- ioccheck.dist
- lexicon (python311Packages.dns-lexicon)
- lexicon.dist (python311Packages.dns-lexicon.dist)
- qt5.qutebrowser (libsForQt5.qutebrowser)
- qt5.qutebrowser.dist (libsForQt5.qutebrowser.dist)
- python310Packages.asyncwhois
- python310Packages.asyncwhois.dist
- python310Packages.certauth
- python310Packages.certauth.dist
- python310Packages.certbot-dns-ovh
- python310Packages.certbot-dns-ovh.dist
- python310Packages.corsair-scan
- python310Packages.corsair-scan.dist
- python310Packages.dns-lexicon
- python310Packages.dns-lexicon.dist
- python310Packages.scrapy
- python310Packages.scrapy-deltafetch
- python310Packages.scrapy-deltafetch.dist
- python310Packages.scrapy-fake-useragent
- python310Packages.scrapy-fake-useragent.dist
- python310Packages.scrapy-splash
- python310Packages.scrapy-splash.dist
- python310Packages.scrapy.dist
- python310Packages.shodan
- python310Packages.shodan.dist
- python310Packages.surt
- python310Packages.surt.dist
- python310Packages.tldextract
- python310Packages.tldextract.dist
- python310Packages.wsgiprox
- python310Packages.wsgiprox.dist
- python311Packages.asyncwhois
- python311Packages.asyncwhois.dist
- python311Packages.certauth
- python311Packages.certauth.dist
- python311Packages.certbot-dns-ovh
- python311Packages.certbot-dns-ovh.dist
- python311Packages.scrapy
- python311Packages.scrapy-deltafetch
- python311Packages.scrapy-deltafetch.dist
- python311Packages.scrapy-fake-useragent
- python311Packages.scrapy-fake-useragent.dist
- python311Packages.scrapy-splash
- python311Packages.scrapy-splash.dist
- python311Packages.scrapy.dist
- python311Packages.shodan
- python311Packages.shodan.dist
- python311Packages.surt
- python311Packages.surt.dist
- python311Packages.tldextract
- python311Packages.tldextract.dist
- python311Packages.wsgiprox
- python311Packages.wsgiprox.dist
- qutebrowser
- qutebrowser.dist
- sewer
- sewer.dist
- theharvester
- theharvester.dist
- wtfis
- wtfis.dist

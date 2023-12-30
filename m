From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.zope-exceptions: 4.6 -> 5.0.1; rename from zope_exceptions
Date: Sat, 30 Dec 2023 10:02:27 +0000
Message-ID: <266973.c1872496278@nixpkgs.nixlore.dev>
In-Reply-To: <266973@nixpkgs.nixlore.dev>
References: <266973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266973#issuecomment-1872496278
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266973` at 6d2655d7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.connexion <https://gist.github.com/natsukium/c7ddf9805f16b9818483a36119c36e4d>
- python310Packages.repoze_sphinx_autointerface <https://gist.github.com/natsukium/962242e41ca94c8fbe66a52de5baa70a>
- python311Packages.connexion <https://gist.github.com/natsukium/aac3849a1ffe57c8a3b4a1bef50c8514>
- python311Packages.repoze_sphinx_autointerface <https://gist.github.com/natsukium/da582c82ab540f8677f04c22475b237c>

  148 packages built successfully:

- apache-airflow
- awslimitchecker
- backblaze-b2
- buildbot
- buildbot-full
- buildbot-ui
- bump2version
- certbot (python311Packages.certbot)
- certbot-full
- check-esxi-hardware
- deja-dup
- devpi-client
- devpi-server
- duplicity
- duply
- fusesoc
- giara
- mailman
- mailman-hyperkitty
- pdb2pqr (python311Packages.pdb2pqr)
- python310Packages.aiohttp-apispec
- python310Packages.approvaltests
- python310Packages.b2sdk
- python310Packages.btrees
- python310Packages.certbot
- python310Packages.certbot-dns-cloudflare
- python310Packages.certbot-dns-google
- python310Packages.certbot-dns-inwx
- python310Packages.certbot-dns-ovh
- python310Packages.certbot-dns-rfc2136
- python310Packages.certbot-dns-route53
- python310Packages.cornice
- python310Packages.cypherpunkpay
- python310Packages.deform
- python310Packages.django-simple-captcha
- python310Packages.gcal-sync
- python310Packages.ghdiff
- python310Packages.ical
- python310Packages.logfury
- python310Packages.okonomiyaki
- python310Packages.openerz-api
- python310Packages.pdb2pqr
- python310Packages.praw
- python310Packages.prawcore
- python310Packages.pyipv8
- python310Packages.pykwalify
- python310Packages.pypugjs
- python310Packages.pyradiomics
- python310Packages.pyrainbird
- python310Packages.pyramid
- python310Packages.pyramid-chameleon
- python310Packages.pyramid-exclog
- python310Packages.pyramid-jinja2
- python310Packages.pyramid-mako
- python310Packages.pyramid-multiauth
- python310Packages.pytest-golden
- python310Packages.pywbem
- python310Packages.robotframework-selenium2library
- python310Packages.robotframework-seleniumlibrary
- python310Packages.scrapy
- python310Packages.scrapy-deltafetch
- python310Packages.scrapy-fake-useragent
- python310Packages.scrapy-splash
- python310Packages.simplesat
- python310Packages.slack-bolt
- python310Packages.sopel
- python310Packages.splinter
- python310Packages.testfixtures
- python310Packages.webargs
- python310Packages.west
- python310Packages.z3c-checkversions
- python310Packages.zconfig
- python310Packages.zdaemon
- python310Packages.zodb
- python310Packages.zope-component
- python310Packages.zope-configuration
- python310Packages.zope-contenttype
- python310Packages.zope-exceptions
- python310Packages.zope-i18nmessageid
- python310Packages.zope-testbrowser
- python310Packages.zope_size
- python310Packages.zope_testrunner
- python311Packages.aiohttp-apispec
- python311Packages.approvaltests
- python311Packages.b2sdk
- python311Packages.btrees
- python311Packages.certbot-dns-cloudflare
- python311Packages.certbot-dns-google
- python311Packages.certbot-dns-inwx
- python311Packages.certbot-dns-ovh
- python311Packages.certbot-dns-rfc2136
- python311Packages.certbot-dns-route53
- python311Packages.cornice
- python311Packages.cypherpunkpay
- python311Packages.deform
- python311Packages.django-simple-captcha
- python311Packages.gcal-sync
- python311Packages.ghdiff
- python311Packages.ical
- python311Packages.logfury
- python311Packages.okonomiyaki
- python311Packages.openerz-api
- python311Packages.praw
- python311Packages.prawcore
- python311Packages.pyipv8
- python311Packages.pykwalify
- python311Packages.pypugjs
- python311Packages.pyradiomics
- python311Packages.pyrainbird
- python311Packages.pyramid
- python311Packages.pyramid-chameleon
- python311Packages.pyramid-exclog
- python311Packages.pyramid-jinja2
- python311Packages.pyramid-mako
- python311Packages.pyramid-multiauth
- python311Packages.pytest-golden
- python311Packages.pywbem
- python311Packages.robotframework-selenium2library
- python311Packages.robotframework-seleniumlibrary
- python311Packages.scrapy
- python311Packages.scrapy-deltafetch
- python311Packages.scrapy-fake-useragent
- python311Packages.scrapy-splash
- python311Packages.simplesat
- python311Packages.slack-bolt
- python311Packages.sopel
- python311Packages.splinter
- python311Packages.testfixtures
- python311Packages.webargs
- python311Packages.west
- python311Packages.z3c-checkversions
- python311Packages.zconfig
- python311Packages.zdaemon
- python311Packages.zodb
- python311Packages.zope-component
- python311Packages.zope-configuration
- python311Packages.zope-contenttype
- python311Packages.zope-exceptions
- python311Packages.zope-i18nmessageid
- python311Packages.zope-testbrowser
- python311Packages.zope_size
- python311Packages.zope_testrunner
- seahub
- tribler
- visidata
- vulnix
- vulnix.doc
- vulnix.man

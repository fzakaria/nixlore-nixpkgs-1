From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.zope-configuration: 4.4.1 -> 5.0; rename frome zope_configuration
Date: Sat, 11 Nov 2023 18:47:05 +0000
Message-ID: <266888.c1806889640@nixpkgs.nixlore.dev>
In-Reply-To: <266888@nixpkgs.nixlore.dev>
References: <266888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266888#issuecomment-1806889640
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266888` at 98b74e8a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- apache-airflow
- fusesoc
- python310Packages.connexion <https://gist.github.com/natsukium/3c9d1250804380df68dcda02b6fc637b>
- python310Packages.robotframework-selenium2library
- python310Packages.robotframework-seleniumlibrary <https://gist.github.com/natsukium/2a99c69dc2d506776ce679d563346eec>
- python311Packages.connexion <https://gist.github.com/natsukium/ccc3e9b7f369b0844b844fc41c9b91d3>
- python311Packages.robotframework-selenium2library
- python311Packages.robotframework-seleniumlibrary <https://gist.github.com/natsukium/995c6e8d678edd4718a84fd61568f4ea>

  116 packages built successfully:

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
- giara
- home-assistant-component-tests.google
- home-assistant-component-tests.local_calendar
- home-assistant-component-tests.local_todo
- home-assistant-component-tests.openerz
- home-assistant-component-tests.rainbird
- home-assistant-component-tests.reddit
- mailman
- mailman-hyperkitty
- pdb2pqr (python311Packages.pdb2pqr)
- python310Packages.aiohttp-apispec
- python310Packages.approvaltests
- python310Packages.b2sdk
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
- python310Packages.ical
- python310Packages.logfury
- python310Packages.okonomiyaki
- python310Packages.openerz-api
- python310Packages.pdb2pqr
- python310Packages.praw
- python310Packages.prawcore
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
- python310Packages.scrapy
- python310Packages.scrapy-deltafetch
- python310Packages.scrapy-fake-useragent
- python310Packages.scrapy-splash
- python310Packages.simplesat
- python310Packages.slack-bolt
- python310Packages.sopel
- python310Packages.testfixtures
- python310Packages.webargs
- python310Packages.west
- python310Packages.zope-component
- python310Packages.zope-configuration
- python311Packages.aiohttp-apispec
- python311Packages.approvaltests
- python311Packages.b2sdk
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
- python311Packages.ical
- python311Packages.logfury
- python311Packages.okonomiyaki
- python311Packages.openerz-api
- python311Packages.praw
- python311Packages.prawcore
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
- python311Packages.scrapy
- python311Packages.scrapy-deltafetch
- python311Packages.scrapy-fake-useragent
- python311Packages.scrapy-splash
- python311Packages.simplesat
- python311Packages.slack-bolt
- python311Packages.sopel
- python311Packages.testfixtures
- python311Packages.webargs
- python311Packages.west
- python311Packages.zope-component
- python311Packages.zope-configuration
- seahub
- visidata

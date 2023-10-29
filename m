From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocsinventory-agent: init at 2.10.1
Date: Sun, 29 Oct 2023 18:11:48 +0000
Message-ID: <264172.r1703015819@nixpkgs.nixlore.dev>
In-Reply-To: <264172@nixpkgs.nixlore.dev>
References: <264172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264172#pullrequestreview-1703015819
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you so much for working on this! It builds fine for me and seems to work as expected.

```sh
> sudo ./results/ocsinventory-agent/bin/ocsinventory-agent --help

Usage:
	--backend-collect-timeout set a max delay time of one action (search package id, ...) is set (600)
	--basevardir=/path  indicate the directory where should the agent store its files (/var/lib/ocsinventory-agent)
	-d  --daemon        detach the agent in background (0)
	   --debug         debug mode (0)
	   --devlib        search for Backend mod in ./lib only (0)
	-f --force          always send data to server (Don't ask before) (0)
	-i --info           verbose mode (1)
	--lazy              do not contact the server more than one time during the PROLOG_FREQ (0)
	-l --local=DIR      do not contact server but write inventory in DIR directory in XML ()
	  --logfile=FILE   log message in FILE ()
	-p --password=PWD   password for server auth
	-P --proxy=PROXY    proxy address. e.g: http://user:pass@proxy:port ()
	-r --realm=REALM    realm for server auth. e.g: 'Restricted Area' ()
	-s --server=uri     server uri (http://ocsinventory-ng/ocsinventory)
	  --stdout         do not write or post the inventory but print it on STDOUT
	-t --tag=TAG        use TAG as tag (). Will be ignored by server if a value already exists.
	-u --user=USER      user for server auth ()
	  --version        print the version
	-w --wait=seconds   wait a random period before contacting server like --daemon does ()
	--nosoftware        do not return installed software list (0)
	--delaytime	     set a max delay time (in second) if no PROLOG_FREQ is set (3600)
	--scan-homedirs     permit to scan home user directories (0)
	--ssl=0|1           disable or enable SSL communications check (1)
	--ca=FILE           path to CA certificates file in PEM format ()

Manpage:
	See man ocsinventory-agent

Ocsinventory-Agent is released under GNU GPL 2 license
```

Reviewed-by: totoroot <totoroot@users.noreply.github.com>

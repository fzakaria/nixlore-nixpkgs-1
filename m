From: "lynatic1337" <lynatic1337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.tsme-test: init at 6.6.68-unstable-2022-12-07
Date: Sun, 27 Oct 2024 22:01:09 +0000
Message-ID: <351062.c2440189937@nixpkgs.nixlore.dev>
In-Reply-To: <351062@nixpkgs.nixlore.dev>
References: <351062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351062#issuecomment-2440189937
X-GitHub-Login: lynatic1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zi3m5f thanks for the other suggestions, implemented them as well. Package is now renamed to tsme-test, in case AMD decides to add separate modules/tools for other memory-encryption systems we have to change the name back but considering the fact they haven't added any other modules in years...

INSTALL_MOD_PATH was left over from an old version and does nothing, apologies for not noticing.

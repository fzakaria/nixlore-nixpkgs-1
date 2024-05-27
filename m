From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman: drop slirp4netns which has been replaced by passt
Date: Mon, 27 May 2024 12:01:24 +0000
Message-ID: <313670.c2133332420@nixpkgs.nixlore.dev>
In-Reply-To: <313670@nixpkgs.nixlore.dev>
References: <313670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313670#issuecomment-2133332420
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, currently it's possible due to it's still included to switch back through:
```
virtualisation.containers.containersConf.settings.network.default_rootless_network_cmd = "slirp4netns";
```

e.g. if you are experiencing issue with the switch as I did initially - so I would ask if it's viable to make it optional and/or add an option/check the option when building the config to include it?

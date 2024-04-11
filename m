From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gns3-server: ubridge doesn't work
Date: Thu, 11 Apr 2024 20:26:32 +0000
Message-ID: <292258.c2050473171@nixpkgs.nixlore.dev>
In-Reply-To: <292258@nixpkgs.nixlore.dev>
References: <292258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292258#issuecomment-2050473171
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the PR to remove SystemD hardenings: https://github.com/NixOS/nixpkgs/pull/303442

I have tested it on my workstation and it fixes the problems with ubridge on my workstation:

```console
base_node.py:701 Starting new uBridge hypervisor 0.0.0.0:36177
hypervisor.py:169 starting ubridge: ['/run/wrappers/bin/ubridge', '-H', '0.0.0.0:36177']
hypervisor.py:179 ubridge started PID=292152
base_node.py:704 Hypervisor 0.0.0.0:36177 has successfully started
ubridge_hypervisor.py:83 Connected to uBridge hypervisor on 127.0.0.1:36177 after 0.1015 seconds
```

I would need help from someone to review the PR and also test the patch, please :pray:

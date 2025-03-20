From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd: 3.5.16 -> 3.5.19
Date: Thu, 20 Mar 2025 21:40:34 +0000
Message-ID: <390981.c2741732853@nixpkgs.nixlore.dev>
In-Reply-To: <390981@nixpkgs.nixlore.dev>
References: <390981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390981#issuecomment-2741732853
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhh. I hate to say it but `nix-build -A pkgs.etcd.passthru.tests` works on my machine...

Idk if you need this info but I'm logging off right now and it might be useful so why not:

Outpaths:
```
/nix/store/jjjiib1brbicnagwq74m0mgh3pn12xhr-vm-test-run-etcd
/nix/store/nps3jxczm3lxj78py03kjijnlbr16lqm-vm-test-run-etcd-cluster
/nix/store/39ribv9ajq8y96rfk9sxiqjrfqq74038-vm-test-run-k3s-1.32.2+k3s1-etcd
```

On `8c3af1b67166056d33dece63f595fc947b7c82a4`.

Drvs:
```
/nix/store/0dx2i3sn2kc7kns6is7s8na5flprlp50-vm-test-run-k3s-1.32.2+k3s1-etcd.drv
/nix/store/q63k4rqmwff6zbqg9l8prn0d689wgl8m-vm-test-run-etcd.drv
/nix/store/qf24kxlkjb3q9psd090dzglwkqf15829-vm-test-run-etcd-cluster.drv
```

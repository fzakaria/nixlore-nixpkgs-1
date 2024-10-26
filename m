From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: (77) error setting certificate file
Date: Sat, 26 Oct 2024 11:54:57 +0000
Message-ID: <351312.c2439550110@nixpkgs.nixlore.dev>
In-Reply-To: <351312@nixpkgs.nixlore.dev>
References: <351312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351312#issuecomment-2439550110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
source> error checking the existence of https://tarballs.nixos.org//sha256-Qcie7sbXcMbQkMoFIYBfttmvlYooESdSk2DyebHKPlk=:
source> curl: (77) error setting certificate file: /nix/store/h8qhspg7pml84z8s4ghrhmx6m77rs161-nss-cacert-3.104/etc/ssl/certs/ca-bundle.crt
source>
source> trying https://github.com/sraoss/pg_ivm/archive/v1.9.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (77) error setting certificate file: /nix/store/h8qhspg7pml84z8s4ghrhmx6m77rs161-nss-cacert-3.104/etc/ssl/certs/ca-bundle.crt
source> error: cannot download source from any mirror
source> error checking the existence of https://tarballs.nixos.org//sha256-t1DpFkPiSfdoGG2NgNT7g1lkvSooZoRoUrix6cBID40=:
source> curl: (77) error setting certificate file: /nix/store/h8qhspg7pml84z8s4ghrhmx6m77rs161-nss-cacert-3.104/etc/ssl/certs/ca-bundle.crt
source>
source> trying https://github.com/citusdata/pg_cron/archive/v1.6.4.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (77) error setting certificate file: /nix/store/h8qhspg7pml84z8s4ghrhmx6m77rs161-nss-cacert-3.104/etc/ssl/certs/ca-bundle.crt
source> error: cannot download source from any mirror
```

> Does `/nix/store/pd56ggd50sxnaggw5c533na2w10sncg3-nss-cacert-3.104/etc/ssl/certs/ca-bundle.crt` exists and is not empty?

Yep and it has content.

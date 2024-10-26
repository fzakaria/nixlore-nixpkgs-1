From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qq: 3.2.12-2024.9.27 -> 3.2.13-2024.10.23
Date: Sat, 26 Oct 2024 02:53:30 +0000
Message-ID: <351174.c2439196676@nixpkgs.nixlore.dev>
In-Reply-To: <351174@nixpkgs.nixlore.dev>
References: <351174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351174#issuecomment-2439196676
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for some reason I can't review this with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 351174"` :(

```
QQ_3.2.13_241023_amd64_01.deb> building '/nix/store/fq4qbnlwxmm18pjk8hp5k9m7lj05c0gw-QQ_3.2.13_241023_amd64_01.deb.drv'
QQ_3.2.13_241023_amd64_01.deb> error checking the existence of https://tarballs.nixos.org//sha256-H5ACKFVV4AQ3de9UV4i9ejL1WjuuPJhTLTVqK5EcssM=:
QQ_3.2.13_241023_amd64_01.deb> curl: (77) error setting certificate file: /nix/store/h8qhspg7pml84z8s4ghrhmx6m77rs161-nss-cacert-3.104/etc/ssl/certs/ca-bundle.crt
QQ_3.2.13_241023_amd64_01.deb> 
QQ_3.2.13_241023_amd64_01.deb> trying https://dldir1.qq.com/qqfile/qq/QQNT/Linux/QQ_3.2.13_241023_amd64_01.deb
QQ_3.2.13_241023_amd64_01.deb>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
QQ_3.2.13_241023_amd64_01.deb>                                  Dload  Upload   Total   Spent    Left  Speed
QQ_3.2.13_241023_amd64_01.deb>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
QQ_3.2.13_241023_amd64_01.deb> curl: (77) error setting certificate file: /nix/store/h8qhspg7pml84z8s4ghrhmx6m77rs161-nss-cacert-3.104/etc/ssl/certs/ca-bundle.crt
QQ_3.2.13_241023_amd64_01.deb> error: cannot download QQ_3.2.13_241023_amd64_01.deb from any mirror
```

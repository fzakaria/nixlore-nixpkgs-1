From: "lomenzel" <lomenzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libidn2
Date: Tue, 18 Jun 2024 18:15:36 +0000
Message-ID: <315742.c2176694722@nixpkgs.nixlore.dev>
In-Reply-To: <315742@nixpkgs.nixlore.dev>
References: <315742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315742#issuecomment-2176694722
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building libidn2 by itself seems to work just fine
```
leonard@laptop: /home/leonard  
➜   nix build nixpkgs#steam --impure
error: builder for '/nix/store/vscv4yqqm99f379v2icqjy3z24frjbfq-libidn2-2.3.7.drv' failed with exit code 1;
       last 1 log lines:
       > error: executing '/nix/store/3c54hwp1zji0h8yl66860cp8zp2vsrzv-bash-5.2p26/bin/bash': No such file or directory
       For full logs, run 'nix log /nix/store/vscv4yqqm99f379v2icqjy3z24frjbfq-libidn2-2.3.7.drv'.
error: 1 dependencies of derivation '/nix/store/pra7k37v60qmys1j06da8f90kd0095x0-steam-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yn6v75bqhkld8825mv1l0iy4q13h1hkf-steam-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gbjs09288qhi1hy4vixr926w5iz9npyq-steam-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/66dll4dcy9d31svp6fspysiwj853cyq7-steam.drv' failed to build
leonard@laptop: /home/leonard  
➜   nix build nixpkgs#libidn2
leonard@laptop: /home/leonard  
➜   
```
i dont know why this happens.

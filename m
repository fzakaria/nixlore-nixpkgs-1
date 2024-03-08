From: "adham-omran" <adham-omran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: surge-XT
Date: Fri, 08 Mar 2024 10:17:37 +0000
Message-ID: <293558.c1985424827@nixpkgs.nixlore.dev>
In-Reply-To: <293558@nixpkgs.nixlore.dev>
References: <293558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293558#issuecomment-1985424827
X-GitHub-Login: adham-omran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also having the same issue, running `unstable`.
```
error: hash mismatch in fixed-output derivation '/nix/store/g97ilhgr8hvpn55d19gxcs1xjs6pfcxz-source.drv':
         specified: sha256-q6qs/OhIakF+Gc8Da3pnfkUGYDUoJbvee0o8dfrRI2U=
            got:    sha256-xjI+hslSq5zkinfCBoMCfcbNx8rPXqxNJS7+4gZ/Plk=
error: 1 dependencies of derivation '/nix/store/ndz0bqdg6pzixnr3p448synmg9yl8si1-surge-XT-1.3.1.drv' failed to build
```

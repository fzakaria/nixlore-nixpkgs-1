From: "suntropez" <suntropez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.pip from `master` fails due to `tomli` missing for `sphinx`
Date: Mon, 06 May 2024 15:07:56 +0000
Message-ID: <308864.c2096260184@nixpkgs.nixlore.dev>
In-Reply-To: <308864@nixpkgs.nixlore.dev>
References: <308864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308864#issuecomment-2096260184
X-GitHub-Login: suntropez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm this now works:
```
nix build 'nixpkgs/staging-next#python310Packages.pip' --print-out-paths
/nix/store/g5hm4vnbvpkwydxaz7ks5n393815ci3c-python3.10-pip-24.0-man
/nix/store/sdjrnwkyzsf90hzxijphk0bsj4pyz1vl-python3.10-pip-24.0
```

and that `master` does not.

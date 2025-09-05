From: "mastoca" <mastoca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distroav: 6.0.0 -> 6.1.1, ndi-6: 6.1.1 -> 6.2.0
Date: Fri, 05 Sep 2025 01:48:17 +0000
Message-ID: <422537.c3256806710@nixpkgs.nixlore.dev>
In-Reply-To: <422537@nixpkgs.nixlore.dev>
References: <422537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422537#issuecomment-3256806710
X-GitHub-Login: mastoca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it appears the hash has changed

```text
error: hash mismatch in fixed-output derivation '/nix/store/bwp89d8gm9f0kymrsr7nvf49hqj9k0db-Install_NDI_SDK_v6_Linux.tar.gz.drv':
         specified: sha256-10pxvHLYbQ1p3NKSTC1I3YAFkPbYSCenXTEWukqy5TY=
            got:    sha256-C99mJkUn+L43+iLt3SuFFLmGilik2D+AoH2+tHnuFNQ=
error: 1 dependencies of derivation '/nix/store/m6nsvps0ryw7ydsz9gvjlkd6pmfvynh0-ndi-6-6.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wwhswh1jicca9z1ybkszwn8vwm55j88g-system-path.drv' failed to build
```

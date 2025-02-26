From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Wed, 26 Feb 2025 21:26:01 +0000
Message-ID: <385366.c2686234627@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2686234627
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I `unset` the variable and ran the command again, and now I get:
```
<frozen runpy>:128: RuntimeWarning: 'requests.certs' found in sys.modules after import of package 'requests', but prior to execution of 'requests.certs'; this may result in unpredictable behaviour
/nix/store/fq2xj115kp74svil14pisfcsfb34rjxy-nss-cacert-3.108/etc/ssl/certs/ca-bundle.crt
```
The permissions are `.r-xr-xr-x` with owner `root`. Still have the same error while building.

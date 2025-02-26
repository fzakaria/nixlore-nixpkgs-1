From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Wed, 26 Feb 2025 21:04:41 +0000
Message-ID: <385366.c2686193995@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2686193995
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, thanks for helping out!

Here's the command output:
```
<frozen runpy>:128: RuntimeWarning: 'requests.certs' found in sys.modules after import of package 'requests', but prior to execution of 'requests.certs'; this may result in unpredictable behaviour
/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt
```
I can read the file at `/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt` just fine apparently.
Permissions: `.rwxr-xr-x`, owner is `root`

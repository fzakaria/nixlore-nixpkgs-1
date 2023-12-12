From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.87.1 -> 0.88.0
Date: Tue, 12 Dec 2023 20:02:24 +0000
Message-ID: <273813.c1852720099@nixpkgs.nixlore.dev>
In-Reply-To: <273813@nixpkgs.nixlore.dev>
References: <273813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273813#issuecomment-1852720099
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs some plugin updates too?

```
error: hash mismatch in fixed-output derivation '/nix/store/aawmhz3laf924349ah3817ndjizia2qm-nushell_plugin_formats-0.88.0-vendor.tar.gz.drv':
         specified: sha256-rryKNRCf8i/jlqN5O6+UDvV5tDNxcVxS+KewCaIlZVM=
            got:    sha256-K1ZKz0635yWE16mPtJwlfwt2QrqnwsbDm1ot5nTr0RI=
error: hash mismatch in fixed-output derivation '/nix/store/vjylwy6dihmq345fq779gzsz488kq7fy-nushell_plugin_gstat-0.88.0-vendor.tar.gz.drv':
         specified: sha256-9wUOKj6kMfXEFdYvVBqxme4MRkR6HORx+spTVT9t9VM=
            got:    sha256-veQfK1eeVi15TCEiTZaaNAxUXc0LgjLgfP3WJ6rWtWQ=
error: hash mismatch in fixed-output derivation '/nix/store/x6wph7mqhv8lz0sgl5l1pwv91zmah9ac-nushell_plugin_query-0.88.0-vendor.tar.gz.drv':
         specified: sha256-HCGq0tvSNvWlZBD0Kn9H9qKFW+VgGON3z2ly3qaURSE=
            got:    sha256-oS6FtCNWi5eL+uTlH5DiFrXvtwrE9GyXNL15cSFbBcU=
```

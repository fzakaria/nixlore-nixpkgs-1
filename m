From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monit: Hash mismatch
Date: Wed, 23 Apr 2025 10:59:26 +0000
Message-ID: <400936.c2823905251@nixpkgs.nixlore.dev>
In-Reply-To: <400936@nixpkgs.nixlore.dev>
References: <400936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400936#issuecomment-2823905251
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Just for reference:

```
(C) + nix hash to-sri --type sha256 $(nix-prefetch-url https://fossies.org/linux/privat/monit-5.35.0.tar.gz)
sha256-l2DDqihhH8FDhmZUCs4A1XKk8pdCo6VG1lYodEr19HQ=
``` 
(But somehow I do not manage to download the tar.gz in the terminal, I guess `fossies` blocks `wget` with a 404?

I am preparing a PR to fix the issue.

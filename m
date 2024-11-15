From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: init at 1.0.26
Date: Fri, 15 Nov 2024 23:43:52 +0000
Message-ID: <344289.c2480145427@nixpkgs.nixlore.dev>
In-Reply-To: <344289@nixpkgs.nixlore.dev>
References: <344289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344289#issuecomment-2480145427
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails weirdly.
Just add `x86_64-darwin` to `meta.badPlatforms` with the following comment:
```nix
# error: failed to run custom build command for `aws-lc-sys v0.22.0`
# error: unknown type name 'CCCryptorStatus'
```

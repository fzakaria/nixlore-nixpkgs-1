From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: update derivation hashes
Date: Thu, 01 May 2025 20:08:35 +0000
Message-ID: <403390.c2845659748@nixpkgs.nixlore.dev>
In-Reply-To: <403390@nixpkgs.nixlore.dev>
References: <403390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403390#issuecomment-2845659748
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an issue in the CI:

```
error: hash mismatch in fixed-output derivation '/nix/store/lz289wf30rnx1yxr58q3ig7l74xxs5wf-nh-4.0.3-vendor-staging.drv':
         specified: sha256-BCD0tfDNlQHFM75THRtXM3GegMg/KbREsYllg7Az9ao=
            got:    sha256-cNYPxM2DOLdyq0YcZ0S/WIa3gAx7aTzPp7Zhbtu4PKg=
```

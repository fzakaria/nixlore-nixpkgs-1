From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: init at 5.0.9
Date: Tue, 17 Sep 2024 17:45:51 +0000
Message-ID: <340706.c2356547202@nixpkgs.nixlore.dev>
In-Reply-To: <340706@nixpkgs.nixlore.dev>
References: <340706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340706#issuecomment-2356547202
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a hash mismatch:

```
ocis-pnpm-Progress: resolved 2049, reused 1316, downloaded 0, added 0
error: hash mismatch in fixed-output derivation '/nix/store/dc359zdj1bvhmgxyqq7s4i8vzf572fml-ocis-pnpm-deps.drv':
        likely URL: (unknown)
         specified: sha256-ojrgoyl+xBsgEsx3d3gv5Wf6ziabHoFkEpAoDZcYavo=
            got:    sha256-Aj7dSSbXvzbj/BQVEmU9VGSmCQPZNZPssdrDDvvUYF8=
```

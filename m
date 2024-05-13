From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.13.5 -> 1.14.3
Date: Mon, 13 May 2024 01:47:36 +0000
Message-ID: <311188.c2106491602@nixpkgs.nixlore.dev>
In-Reply-To: <311188@nixpkgs.nixlore.dev>
References: <311188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311188#issuecomment-2106491602
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like ofBorg gets the build error for linux too: https://logs.ofborg.org/?attempt_id=4ada5d40-bb2c-4c07-91b0-6723f62b51cd&key=nixos%2Fnixpkgs.311188

I'm seeing the same hash on aarch64-darwin:

```
error: hash mismatch in fixed-output derivation '/nix/store/b9a9y8snhpyf42i21sw22yqv6wkqii8d-go-ethereum-1.14.3-go-modules.drv':
         specified: sha256-yD4Z7vbi3D3f9xGxRQjnjbTKljtjRLeIHRAdWjSub6U=
            got:    sha256-ugoRsxzJjPOS5yPhwqXhMPuThvyqCWvZD7PBnrkm0sQ=
```

Was the hash perhaps updated before proxyVendor was set to true?

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: 2025.3 -> 2025.5
Date: Sun, 27 Apr 2025 12:13:56 +0000
Message-ID: <387819.c2833428413@nixpkgs.nixlore.dev>
In-Reply-To: <387819@nixpkgs.nixlore.dev>
References: <387819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387819#issuecomment-2833428413
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks with this:

```
> mv: cannot stat '/nix/store/ci59v1s4rqwi2mlkarnp09lnzbz56jnb-mullvad-2025.5/bin/relay_list': No such file or directory
```

So needs someone to look at in more depth.

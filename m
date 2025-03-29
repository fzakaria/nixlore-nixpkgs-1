From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: memoize the API token in `syncthing-init`
Date: Sat, 29 Mar 2025 23:19:37 +0000
Message-ID: <394409.r2727769522@nixpkgs.nixlore.dev>
In-Reply-To: <394409@nixpkgs.nixlore.dev>
References: <394409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394409#pullrequestreview-2727769522
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This seems reasonable to me and most tests still pass, though I think the following needs to be adjusted:

```
nix build .#nixosTests.syncthing-many-devices
```

As it still fails.
I don't have the time currently looking into why it now fails.

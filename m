From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bug fix in signal desktop update script
Date: Wed, 13 Dec 2023 03:17:27 +0000
Message-ID: <273721.c1853203054@nixpkgs.nixlore.dev>
In-Reply-To: <273721@nixpkgs.nixlore.dev>
References: <273721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273721#issuecomment-1853203054
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 nix-build -A signal-desktop-beta
error: expression does not evaluate to a derivation (or a set or list of those)
```
For some reason signal-desktop-beta is not recognized also 

Nor can I see it [here](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=signal-desktop)

Edit: After a bit of debugging, the `signal-desktop-beta.nix` is not called with `callPackage` 

Edit 2: It also fixes the bug with the script

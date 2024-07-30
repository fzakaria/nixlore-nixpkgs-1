From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoserver: 2.25.2 -> 2.25.3
Date: Tue, 30 Jul 2024 09:48:53 +0000
Message-ID: <329855.c2257940932@nixpkgs.nixlore.dev>
In-Reply-To: <329855@nixpkgs.nixlore.dev>
References: <329855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329855#issuecomment-2257940932
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's going on with nixos tests in CI. I just ran on my computer

```
nix-build -A geoserver.tests && echo "Test OK"
/nix/store/4d8yqcang2m2hyf9iax0msixp5dcichv-vm-test-run-geoserver
Test OK
```

and will merge this PR.

From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fetchCargoVendor: inherit pname+version
Date: Fri, 30 May 2025 05:42:03 +0000
Message-ID: <412224.c2921289832@nixpkgs.nixlore.dev>
In-Reply-To: <412224@nixpkgs.nixlore.dev>
References: <412224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412224#issuecomment-2921289832
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point, we should make fetchCargoVendor the default and remove all the:

```nix
useFetchCargoVendor = true;
```

across tens of thousands of packages.

Non fetchCargoVendor method FODs are tied to Rust version sometimes, and they are prone to breakages and hash mismatch when formats change.

CC @TomaSajt @alyssais

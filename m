From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Sun, 14 Jan 2024 00:14:57 +0000
Message-ID: <273807.c1890802901@nixpkgs.nixlore.dev>
In-Reply-To: <273807@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#issuecomment-1890802901
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was a bit careless with the removal of some paths. The test should be working now. Ran

```bash
nix build .#nixosTests.kerberos.heimdal
```

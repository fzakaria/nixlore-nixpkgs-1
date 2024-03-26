From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd (tests timeout)
Date: Tue, 26 Mar 2024 17:33:43 +0000
Message-ID: <299111.c2021067280@nixpkgs.nixlore.dev>
In-Reply-To: <299111@nixpkgs.nixlore.dev>
References: <299111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299111#issuecomment-2021067280
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this was resolved by #298491

I will reiterate the failing build command:

```
nix build 'github:nixos/nixpkgs/nixos-unstable#fprintd'
```

This was run today (March 26) while the PR referenced was merged two days ago (March 24).

I believe this command will fetch that branch every time if necessary to get the latest revision. Am I mistaken?

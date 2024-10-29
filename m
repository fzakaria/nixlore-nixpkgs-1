From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Tue, 29 Oct 2024 07:05:57 +0000
Message-ID: <351734.c2443373957@nixpkgs.nixlore.dev>
In-Reply-To: <351734@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#issuecomment-2443373957
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: `python3Packages.pillow-jpls` works for both `__structuredAttrs = true` and `structuredAttrs = false`, but the build logs of both cases contain the following message:

```
*** Configuring CMake...
CMake Warning:
  Ignoring extra path from command line:

   "'--preset=sysdeps'"

```

This line is also in the build log of `python3Packages.pillow-jpls` on the `master` branch.

Submitting #352042 to fix this.

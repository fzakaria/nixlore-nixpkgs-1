From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.05] python3Packages.cirq: 1.4.1-unstable-2024-09-21 -> 1.5.0
Date: Sun, 01 Jun 2025 18:08:01 +0000
Message-ID: <409974.c2927641479@nixpkgs.nixlore.dev>
In-Reply-To: <409974@nixpkgs.nixlore.dev>
References: <409974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409974#issuecomment-2927641479
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, I think there's something else going on...

**this** PR has:

```
  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
```

Your new fix PR changes it from IsAarch to isAarch64.

Has there been another fix inbetween that we should just add to this PR?

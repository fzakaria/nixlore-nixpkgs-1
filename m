From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop 6.38 fails to start (bus error)
Date: Fri, 17 Nov 2023 21:43:46 +0000
Message-ID: <268050.c1817146133@nixpkgs.nixlore.dev>
In-Reply-To: <268050@nixpkgs.nixlore.dev>
References: <268050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268050#issuecomment-1817146133
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error, as above, is a bus error.

This threw me off track, and I didn't notice the actual cause, as reported by zfs:

```text
errors: Permanent errors have been detected in the following files:

        /nix/store/sbwjsgb6wd6lraphwsklq63d611jnm9w-signal-desktop-6.38.0/lib/Signal/signal-desktop
```

So, local problem, sorry for the noise.

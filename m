From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: 0.25.0 -> 0.25.1
Date: Thu, 27 Feb 2025 01:07:13 +0000
Message-ID: <385346.c2686553816@nixpkgs.nixlore.dev>
In-Reply-To: <385346@nixpkgs.nixlore.dev>
References: <385346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385346#issuecomment-2686553816
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> unpacking source archive /nix/store/7fwpqybd416xy4686b49k5ys1f19ckcm-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./cmd/headscale
       > Running phase: checkPhase
       > panic: open /etc/protocols: operation not permitted
       >
       > goroutine 1 [running]:
       > modernc.org/libc/honnef.co/go/netdb.init.0()
       >         /private/tmp/nix-build-headscale-0.25.1.drv-0/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x640
       > FAIL       github.com/juanfont/headscale/cmd/headscale     0.567s
       > FAIL
```

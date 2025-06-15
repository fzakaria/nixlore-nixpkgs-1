From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] kdePackages: Frameworks 6.14 -> 6.15
Date: Sun, 15 Jun 2025 22:58:23 +0000
Message-ID: <416534.c2974736573@nixpkgs.nixlore.dev>
In-Reply-To: <416534@nixpkgs.nixlore.dev>
References: <416534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416534#issuecomment-2974736573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow solid now draws in dev dependencies. Otherwise LGTM

```
 ➜ rg "(bison|flex|clang)" /nix/store/52fz51mv5z8wl3li4hkxv8p9vhdlyjg0-solid-6.15.0 --binary
/nix/store/52fz51mv5z8wl3li4hkxv8p9vhdlyjg0-solid-6.15.0/bin/solid-hardware6: binary file matches (found "\0" byte around offset 7)

/nix/store/52fz51mv5z8wl3li4hkxv8p9vhdlyjg0-solid-6.15.0/lib/libKF6Solid.so.6.15.0: binary file matches (found "\0" byte around offset 8)
```

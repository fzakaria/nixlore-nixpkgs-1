From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brlcad: 7.34.2 -> 7.38.2
Date: Sat, 11 May 2024 10:18:14 +0000
Message-ID: <279705.c2105664982@nixpkgs.nixlore.dev>
In-Reply-To: <279705@nixpkgs.nixlore.dev>
References: <279705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279705#issuecomment-2105664982
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Facing this on `aarch64-linux`:
```
/build/source/src/other/openNURBS/opennurbs_system.h:704:2: error: #error Either ON_LITTLE_ENDIAN or ON_BIG_ENDIAN must be defined.
  704 | #error Either ON_LITTLE_ENDIAN or ON_BIG_ENDIAN must be defined.
      |  ^~~~~
```

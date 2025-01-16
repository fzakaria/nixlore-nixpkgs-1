From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: add ifc support
Date: Thu, 16 Jan 2025 22:20:15 +0000
Message-ID: <330190.c2597025944@nixpkgs.nixlore.dev>
In-Reply-To: <330190@nixpkgs.nixlore.dev>
References: <330190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330190#issuecomment-2597025944
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe add
```nix
passthru = {
  tests = {
    withIfcSupport = freecad.override { ifcSupport = true; };
  };
};
```

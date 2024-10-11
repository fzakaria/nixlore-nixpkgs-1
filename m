From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Fri, 11 Oct 2024 04:47:42 +0000
Message-ID: <336988.c2406547945@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2406547945
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Capabilites without `CapabilityBoundingSet`:
```
CapInh: 0000000000203500
CapPrm: 0000000000003400
CapEff: 0000000000003400
CapBnd: 000001f3f5fcffff
CapAmb: 0000000000003400
```

Capabilites with `CapabilityBoundingSet`:
```
CapInh: 0000000000003400
CapPrm: 0000000000003400
CapEff: 0000000000003400
CapBnd: 0000000000003400
CapAmb: 0000000000003400
```

The `CapabilityBoundingSet` parameter further limits the processes.

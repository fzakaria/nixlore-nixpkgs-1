From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngtcp2-gnutls: 1.8.0 -> 1.9.1
Date: Thu, 14 Nov 2024 09:46:04 +0000
Message-ID: <355866.c2475872376@nixpkgs.nixlore.dev>
In-Reply-To: <355866@nixpkgs.nixlore.dev>
References: <355866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355866#issuecomment-2475872376
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
router: must succeed: curl --no-buffer 127.0.0.1:9547 | grep -qE '^kea_dhcp4_addresses_assigned_total.*1.0$'
[...]
router # curl: (23) client returned ERROR on write of 6556 bytes
```

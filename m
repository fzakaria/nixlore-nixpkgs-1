From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.librem-ec-acpi: init
Date: Tue, 14 Jan 2025 19:06:33 +0000
Message-ID: <352070.c2590898497@nixpkgs.nixlore.dev>
In-Reply-To: <352070@nixpkgs.nixlore.dev>
References: <352070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352070#issuecomment-2590898497
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that looks like the problem!

```
/build/source/librem_ec_acpi.c:782:10: error: 'struct acpi_driver' has no member named 'owner'
  782 |         .owner = THIS_MODULE,
      |          ^~~~~
```

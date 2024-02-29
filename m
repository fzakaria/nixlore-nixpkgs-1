From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpsl: split outputs
Date: Thu, 29 Feb 2024 07:10:31 +0000
Message-ID: <292260.c1970538288@nixpkgs.nixlore.dev>
In-Reply-To: <292260@nixpkgs.nixlore.dev>
References: <292260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292260#issuecomment-1970538288
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `curl` binary is quite a useful tool, so I do appreciate keeping its runtime closure small.  This changes the du-reported size from 187 068 to 56 784 (KiB).

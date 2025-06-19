From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_15: init at 6.15
Date: Thu, 19 Jun 2025 06:45:39 +0000
Message-ID: <411046.c2986829095@nixpkgs.nixlore.dev>
In-Reply-To: <411046@nixpkgs.nixlore.dev>
References: <411046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411046#issuecomment-2986829095
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This compounds with
```
linux-firmware: 20250509 -> 20250613
```
adding over 60 MiB to the compressed ISO size.

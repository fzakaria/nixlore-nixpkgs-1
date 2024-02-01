From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Thu, 01 Feb 2024 03:35:27 +0000
Message-ID: <285401.c1920442621@nixpkgs.nixlore.dev>
In-Reply-To: <285401@nixpkgs.nixlore.dev>
References: <285401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285401#issuecomment-1920442621
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur @RaitoBezarius ideally qemu-vm should provide an option to override the `systemImage`. However, I avoided making any changes and indirectly used `useBootLoader=false` option as a workaround.

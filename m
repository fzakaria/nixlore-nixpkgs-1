From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netadata: update capabilities
Date: Tue, 10 Jun 2025 11:12:42 +0000
Message-ID: <414823.c2958751357@nixpkgs.nixlore.dev>
In-Reply-To: <414823@nixpkgs.nixlore.dev>
References: <414823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414823#issuecomment-2958751357
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I [just discovered](https://github.com/netdata/netdata/issues/20458#issuecomment-2958726999), `CAP_SYS_RAWIO` is required for `smartctl` to work. So, with this change the SMART data on Linux should function properly.

Thanks!

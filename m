From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: bring back enablePrivSep option, nixos/release-notes: remove duplicate note
Date: Fri, 11 Oct 2024 10:29:24 +0000
Message-ID: <347578.c2407118072@nixpkgs.nixlore.dev>
In-Reply-To: <347578@nixpkgs.nixlore.dev>
References: <347578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347578#issuecomment-2407118072
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean building dhcpcd with `enablePrivSep = true`? As I said earlier, it may be useful on other distros without systemd (hardening).

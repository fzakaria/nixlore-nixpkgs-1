From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix permissions for some collectors
Date: Sun, 15 Sep 2024 15:24:09 +0000
Message-ID: <340073.c2351640713@nixpkgs.nixlore.dev>
In-Reply-To: <340073@nixpkgs.nixlore.dev>
References: <340073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340073#issuecomment-2351640713
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and resolved conflicts after https://github.com/NixOS/nixpkgs/pull/341472

@rhoriguchi @Izorkin please have another look. I've been running this for more than a week on my system with `nvme` and `smartctl` without any issues. Since it's an opt-in feature, it should be safe to merge, IMO.

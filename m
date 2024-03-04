From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Mon, 04 Mar 2024 08:18:46 +0000
Message-ID: <282022.r1913631609@nixpkgs.nixlore.dev>
In-Reply-To: <282022@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#pullrequestreview-1913631609
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! I think this is a good solution that can also serve as a ground for future additions, e.g. using `systemd-veritysetup-generator`. 

I actually think this should work with all other systemd generators that are capable of setting up the root mounts, as even if some have other options (e.g. `roothash` for `systemd-veritysetup-generator`), all that I have looked at seem to be fine with additionally having `root`.

Reviewed-by: msanft <msanft@users.noreply.github.com>

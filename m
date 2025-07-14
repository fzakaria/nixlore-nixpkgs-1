From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 14 Jul 2025 08:47:12 +0000
Message-ID: <413255.c3068465701@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3068465701
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not entirely familiar with the nixpkgs process - what's left to be done for this to be merged? Besides the now-fixed 32-bit issue, this feature seems to be working fine for everyone who tested (thanks again!). The runtime setup needs followup work but that's fine since libraries need to be manually enabled after installation.

---

@valpackett Pretty cool you got it working in the end! I'm assuming the main intent was to document your research and progress here, but if I've overlooked proposed changes to the PR let me know.

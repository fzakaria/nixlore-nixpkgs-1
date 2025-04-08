From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Tue, 08 Apr 2025 05:03:24 +0000
Message-ID: <396177.c2785231410@nixpkgs.nixlore.dev>
In-Reply-To: <396177@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#issuecomment-2785231410
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple updates:

- VM testing (minimal but does work)
- Added activation checking (minimizes activation times when the policy doesn't have to be reinstalled)

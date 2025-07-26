From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix libGL.so.1 access for 3d acceleration
Date: Sat, 26 Jul 2025 13:18:21 +0000
Message-ID: <409005.c3121820708@nixpkgs.nixlore.dev>
In-Reply-To: <409005@nixpkgs.nixlore.dev>
References: <409005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409005#issuecomment-3121820708
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please test if virtualbox works on your system with no modifications and hardening enabled. If not, then try to find out why.
If virtualbox works with no modifications and hardening enabled, try to create a minimal patch set to enable libGL. It does not seem right that patching the libGL path in postPatch should break virtualbox in the way that you described. It could be possible that you have to patch a few more lines.

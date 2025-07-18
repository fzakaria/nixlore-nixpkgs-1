From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix libGL.so.1 access for 3d acceleration
Date: Fri, 18 Jul 2025 17:04:51 +0000
Message-ID: <409005.r3034238422@nixpkgs.nixlore.dev>
In-Reply-To: <409005@nixpkgs.nixlore.dev>
References: <409005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409005#pullrequestreview-3034238422
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please patch the path to libGL in postPatch. It does not seem right, that virtualbox with hardening should break, if it is patched in postPatch. Please check in a clean setup if hardening works at all on your system.

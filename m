From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: add mount to bin path
Date: Sun, 23 Mar 2025 13:36:02 +0000
Message-ID: <392180.r2708586322@nixpkgs.nixlore.dev>
In-Reply-To: <392180@nixpkgs.nixlore.dev>
References: <392180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392180#pullrequestreview-2708586322
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may or may not work, since `mount` on nixos is provided at `/run/wrappers/bin/mount` as a suid binary (more or less the same situation on other distributions), adding it to PATH as a regular binary might not be what you want.

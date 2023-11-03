From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: pin golang
Date: Fri, 03 Nov 2023 20:13:18 +0000
Message-ID: <264136.c1793037809@nixpkgs.nixlore.dev>
In-Reply-To: <264136@nixpkgs.nixlore.dev>
References: <264136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264136#issuecomment-1793037809
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like what we failed to do last time is check vendored modules

with go 1.21 modules content is not "stable"

nix-build -A talosctl.goModules --check

From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goverlay: move to `pkgs/by-name`, link libGL, and distro info fix
Date: Wed, 12 Feb 2025 00:40:09 +0000
Message-ID: <379786.c2652373683@nixpkgs.nixlore.dev>
In-Reply-To: <379786@nixpkgs.nixlore.dev>
References: <379786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379786#issuecomment-2652373683
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rpath is added in line 68, not sure why that doesn't work

Does seem odd. I wonder if this worked earlier, but somehow a change to the qt wrapper function started overwriting those changes? Just speculating here.

From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: cannot set modified EDID binaries. "Requesting EDID firmware ... failed (err=-2)"
Date: Tue, 09 Jan 2024 13:42:24 +0000
Message-ID: <279739.c1883071882@nixpkgs.nixlore.dev>
In-Reply-To: <279739@nixpkgs.nixlore.dev>
References: <279739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279739#issuecomment-1883071882
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my commit with a functional EDID loaded from initrd :tada: 
https://github.com/soupglasses/coturnix/commit/2c221654db1a30804ffd7da840d69313eb92ae76

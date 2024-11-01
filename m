From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.openusd
Date: Fri, 01 Nov 2024 14:25:26 +0000
Message-ID: <352873.c2451962664@nixpkgs.nixlore.dev>
In-Reply-To: <352873@nixpkgs.nixlore.dev>
References: <352873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352873#issuecomment-2451962664
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I guess it's this update here https://github.com/NixOS/nixpkgs/commit/211e2f9f97256c1c27f6d8c4aa964e8bae3d988f

I missed that when opening my own PR to update openusd a couple of days ago: https://github.com/NixOS/nixpkgs/pull/351902

I suspect it only needs to update the patch commit like in my PR, but I can look into it more in a couple of days.

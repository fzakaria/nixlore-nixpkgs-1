From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweethome3d: fix startup issue and upgrade JDK
Date: Tue, 30 Jan 2024 13:27:50 +0000
Message-ID: <284982.r1851268842@nixpkgs.nixlore.dev>
In-Reply-To: <284982@nixpkgs.nixlore.dev>
References: <284982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284982#pullrequestreview-1851268842
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, tested on sway :+1: 

Just stumbled over `mainProgram`: in my opinion it seems completely fine here to reference an attribute also used to reference the executable in the buildPhase. I saw that #281490 wants to enforce the setting to be a hard-coded string. Maybe the documented requirements for `mainProgram` don't need to be so strict.

Reviewed-by: WilliButz <WilliButz@users.noreply.github.com>

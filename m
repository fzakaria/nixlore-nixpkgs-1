From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosMinimal: init - nixos with minimal modules
Date: Mon, 19 May 2025 07:39:25 +0000
Message-ID: <401751.r2849702400@nixpkgs.nixlore.dev>
In-Reply-To: <401751@nixpkgs.nixlore.dev>
References: <401751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401751#pullrequestreview-2849702400
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much better in terms of accidental complexity. Only remaining issue: how do we prevent this from bitrotting frequently?
Is this best-effort with async fixes, or is the plan to add CI for it?

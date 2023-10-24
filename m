From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "stack smashing detected" since recent 23.05 upstream change when entering nix-shell with buildFHSUserEnv
Date: Tue, 24 Oct 2023 06:44:53 +0000
Message-ID: <262080.c1776620954@nixpkgs.nixlore.dev>
In-Reply-To: <262080@nixpkgs.nixlore.dev>
References: <262080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262080#issuecomment-1776620954
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danc86 thanks for the investigation! @blitz and I try to debug the issue further in a session today - let's see if we trace down the root cause and possibly find solution

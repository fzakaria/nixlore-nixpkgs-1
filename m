From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF output is affected by gcc.arch/tune
Date: Tue, 11 Feb 2025 17:14:49 +0000
Message-ID: <381223.c2651505415@nixpkgs.nixlore.dev>
In-Reply-To: <381223@nixpkgs.nixlore.dev>
References: <381223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381223#issuecomment-2651505415
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I completely follow, but it seems like you're changing the gcc architecture and OVMFFull is failing to build the Microsoft vars? Does it work without these Microsoft vars, at the cost of their use in secureboot?

If you are changing the gcc architecture flags, then unfortunately I will have little to offer in the way of help. I consider this a self-supported, advanced, setting, and would expect users doing this to ideally provide a suggested fix if they want to ensure support for this configuration.

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Thu, 06 Feb 2025 17:01:10 +0000
Message-ID: <351158.c2640477262@nixpkgs.nixlore.dev>
In-Reply-To: <351158@nixpkgs.nixlore.dev>
References: <351158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351158#issuecomment-2640477262
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the option type error might work fine for most people.

You haven't talked to nix beginners in a while... that's exactly the kind of error they complain about. Anyone who could read the error probably wouldn't make a mistake like putting an arbitrary string in stateVersion.

> changing the module system is incredibly out-of-scope and would delay this by another few years.

Obviously, which is why I went for low-hanging fruit that seemed as non-controversial as possible.

I'm fine with either the stricter or looser check, if it's too strict it can always be loosened anyway.

From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make ``HAProxy`` configuration more Nix-friendly using structured options instead of raw strings
Date: Tue, 13 May 2025 09:03:46 +0000
Message-ID: <406223.c2875638934@nixpkgs.nixlore.dev>
In-Reply-To: <406223@nixpkgs.nixlore.dev>
References: <406223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406223#issuecomment-2875638934
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey!
I'm definitely not opposed to implementing RFC 0042, but HAProxy syntax is quite vast and a lot of concepts don't really map all too well to Nix.

I think the complex syntax would require either a solution with barely any config-awareness or mapping all the config statements to get a decently ergonomic result.

Given that ordering also matters, usability in general might be limited without priorities or something.

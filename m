From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zapret: improvements
Date: Wed, 16 Oct 2024 15:18:03 +0000
Message-ID: <348941.c2417142367@nixpkgs.nixlore.dev>
In-Reply-To: <348941@nixpkgs.nixlore.dev>
References: <348941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348941#issuecomment-2417142367
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Pre-configured targets.
> 
> I don't think that's good idea. Every user should have it's own zapret configuration, depending on provider. It's specially bad, considering RKN (russian "ministry" of censorship) may see this specific configuration.

Thanks for the input! I agree with you. But even when it's just a list of domains for that service? I honestly also don't really want to support that list and new services. I guess you're right, I'll cross that one out.

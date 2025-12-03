From: "JohnHH" <JohnHH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mythtv: Metadata lookup scripts not provided
Date: Wed, 03 Dec 2025 19:15:31 +0000
Message-ID: <403460.c3608434163@nixpkgs.nixlore.dev>
In-Reply-To: <403460@nixpkgs.nixlore.dev>
References: <403460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403460#issuecomment-3608434163
X-GitHub-Login: JohnHH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not using nixpkgs, but had a similar issue on Gentoo. The issue there was that the python bindings were not generated. In my case, this was because the python pip and wheel packages were not installed before compiling mythtv. I'm not sure if this is the problem here, but might worth looking at.

If the build output when building mythtv includes this message: WARNING: disabling Python bindings; missing pip, wheel

then, this is the same issue.

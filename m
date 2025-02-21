From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa.drivers: 24.3.1 version bump introduces huge closure size up (938.9 MiB -> 2.0 GiB)
Date: Fri, 21 Feb 2025 13:44:56 +0000
Message-ID: <383936.c2674592427@nixpkgs.nixlore.dev>
In-Reply-To: <383936@nixpkgs.nixlore.dev>
References: <383936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383936#issuecomment-2674592427
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upstream change: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/30494

That PR removes a bunch of indirections, which means things are a lot more coupled now. I'm not really sure we can do much about this, and I'll probably drop the OpenCL output separation for Mesa 25.0 entirely.

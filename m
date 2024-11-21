From: "netpleb" <netpleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] frigate: coral tpu support, audio model, nvidia ffmpeg hwaccel, other fixes
Date: Thu, 21 Nov 2024 20:34:16 +0000
Message-ID: <357717.c2492252569@nixpkgs.nixlore.dev>
In-Reply-To: <357717@nixpkgs.nixlore.dev>
References: <357717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357717#issuecomment-2492252569
X-GitHub-Login: netpleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I had originally commented on the wrong issue (#188719). @mweinelt I am happy to give this a try. It is pretty much exactly the fix I have been looking for! I have a flakes based system with a nixpkgs input pointed at nixpkgs-unstable. How would you suggest is the best way for me to try out your PR and report back? Do I need to somehow disable the existing nixpkgs frigate module?

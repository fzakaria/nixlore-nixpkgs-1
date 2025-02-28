From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: listenOptions doesn't take effec
Date: Fri, 28 Feb 2025 17:01:36 +0000
Message-ID: <383904.c2691137070@nixpkgs.nixlore.dev>
In-Reply-To: <383904@nixpkgs.nixlore.dev>
References: <383904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383904#issuecomment-2691137070
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not trying to be greedy. 😉 NixOS has, in my limited experience, a good record of taking care of all the minutiae where services are involved, abstracting away the need to handle many aspects of systemd. It feels strange to me that the usually sufficient `nixos-rebuild switch` does not work in the case of Docker listeningOptions. A bunch of people have spent/wasted a lot of combined time dealing with this issue.

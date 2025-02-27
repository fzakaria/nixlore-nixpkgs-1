From: "elikoga" <elikoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: listenOptions doesn't take effec
Date: Thu, 27 Feb 2025 19:26:47 +0000
Message-ID: <383904.c2688908944@nixpkgs.nixlore.dev>
In-Reply-To: <383904@nixpkgs.nixlore.dev>
References: <383904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383904#issuecomment-2688908944
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would expect, netstat -lpnt to show a process listening on the specified port, but that's not the case

Why? This whole thing is with systemd socket which is an on-demand whatever starting service. I am sure they have some tricks up theirs sleeves to do something. Could you try if you have never tried before yet?

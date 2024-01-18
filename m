From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpid: Disable network access
Date: Thu, 18 Jan 2024 08:45:11 +0000
Message-ID: <281529.c1898036970@nixpkgs.nixlore.dev>
In-Reply-To: <281529@nixpkgs.nixlore.dev>
References: <281529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281529#issuecomment-1898036970
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'm totally for more service hardening and am happy to review and merge. Just ping me.

As you can see there are a lot of possibilities and one has to consider every possible use case of a given service. It's always a plus to have operational experience with a service. Most of the time, it is not trivial to determine all edge cases and testing can the time-consuming. Generalizations for specifying hardening concisely is also hard. That's why systemd has so many different knobs. Sadly there are no simple solutions. In the best case, upstream has suggestions for hardening since they know their software best.

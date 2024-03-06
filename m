From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: grafana on aarch64-darwin
Date: Wed, 06 Mar 2024 19:47:21 +0000
Message-ID: <273998.c1981665798@nixpkgs.nixlore.dev>
In-Reply-To: <273998@nixpkgs.nixlore.dev>
References: <273998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273998#issuecomment-1981665798
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shivaraj-bh would you mind checking if https://github.com/NixOS/nixpkgs/pull/292997 solves the core issue for you (you'll probably need to adjust yarn's supported systems locally, but other than that there shouldn't be much to do).

Because if that's the case, that'd be my preferred solution (and another argument in favor of that patch).

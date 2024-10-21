From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc: breaking changes between version 5.21.0 and 6.0.1
Date: Mon, 21 Oct 2024 08:56:53 +0000
Message-ID: <338793.c2426040292@nixpkgs.nixlore.dev>
In-Reply-To: <338793@nixpkgs.nixlore.dev>
References: <338793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338793#issuecomment-2426040292
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for being slow on this - I'm dealing with some health issues.
You were right - I did have lxc in my environment.systemPackages. Removing that fixed the issue and we're running on 24.05 again smoothly.

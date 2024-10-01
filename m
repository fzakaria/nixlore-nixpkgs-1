From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu: init at 22.1.0
Date: Tue, 01 Oct 2024 01:01:01 +0000
Message-ID: <345248.c2384576533@nixpkgs.nixlore.dev>
In-Reply-To: <345248@nixpkgs.nixlore.dev>
References: <345248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345248#issuecomment-2384576533
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec Then it is a bug in `buildRustPackage`. I can't do anything with it. As far as I know, darwin disable sandbox by default. So It shouldn't be a big problem.

From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] websurfx: init at 1.20.7
Date: Thu, 28 Nov 2024 00:12:53 +0000
Message-ID: <359459.c2505030345@nixpkgs.nixlore.dev>
In-Reply-To: <359459@nixpkgs.nixlore.dev>
References: <359459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359459#issuecomment-2505030345
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> ### `x86_64-linux`
> ✅ 1 package built:
> 
> 
> i can build fine but there is no default config so it crashes immediately. Should the default config be copied over like the AUR package does?

Yes it is the best way to proceed imo, I added the default configuration in the package.

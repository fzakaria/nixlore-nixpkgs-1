From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Mon, 17 Feb 2025 09:07:14 +0000
Message-ID: <380691.c2662475592@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#issuecomment-2662475592
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I could allow both `https://github.com/<plugin>` and `<plugin>`, but that would be tricky to parse
>
> For an initial over-simplified implementation, could you assume a string that contains `"/"` is a URL, while a string that does not is a plugin name?

I would like to keep the function simple and don't give it access to the entire generated.json file

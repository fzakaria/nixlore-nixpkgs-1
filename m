From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blink-cmp: init at 0.3.1
Date: Thu, 17 Oct 2024 09:39:17 +0000
Message-ID: <348105.c2419050471@nixpkgs.nixlore.dev>
In-Reply-To: <348105@nixpkgs.nixlore.dev>
References: <348105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348105#issuecomment-2419050471
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will look into your suggestions once I get back to my laptop. Also do I have to manually add myself to maintainers or is it done automatically?

Good catch, this vim package can't be auto updated with the vim plugin update script, so please add yourself as a maintainer. You will need to edit the `maintainer-list.nix` file in a seperate commit, you can find more info about that process in the top of that file and probably in the contributing guide.

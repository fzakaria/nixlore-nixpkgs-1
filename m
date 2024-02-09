From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update netsurf.browser and netsurf.lib*, fix on darwin
Date: Fri, 09 Feb 2024 14:02:53 +0000
Message-ID: <285118.c1935988298@nixpkgs.nixlore.dev>
In-Reply-To: <285118@nixpkgs.nixlore.dev>
References: <285118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285118#issuecomment-1935988298
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not undrafted it yet as it still breaks `imv` and `toppler`, should that be ignored? I haven't quite figured out why they break yet. Also, the results from @wegank are a bit surprising as it builds fine on my aarch64-darwin machine.

On aarch64-darwin, there are also some missing text strings in the preferences pane.

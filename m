From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ed-odyssey-materials-helper: init at 2.156
Date: Wed, 26 Mar 2025 20:41:31 +0000
Message-ID: <389035.c2755700977@nixpkgs.nixlore.dev>
In-Reply-To: <389035@nixpkgs.nixlore.dev>
References: <389035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389035#issuecomment-2755700977
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it looks like that although this makes the edomh: URL work with `xdg-open` it doesn't with Firefox (`Prevented navigation to [...] due to an unknown protocol.`) Does that mean running `xdg-mime default` is still neccesary?

Edit: think it does actually work properly in firefox, I'm confused

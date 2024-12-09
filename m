From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Camelot fails because of missing ghostscript dependency
Date: Mon, 09 Dec 2024 20:42:42 +0000
Message-ID: <362939.c2529404497@nixpkgs.nixlore.dev>
In-Reply-To: <362939@nixpkgs.nixlore.dev>
References: <362939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362939#issuecomment-2529404497
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestion. I'm not too familiar with devenv but (among other things) it sounds like it makes it easy to use packages from various versions of nixpkgs. Is that right? In that case, are you suggesting I take an old version of camelot, or that the ghostscript python package was previously available in nixpkgs?

I tried pinning nixpkgs to rev b6dbd73a77ba76f2d14ac3b7e319c3dae1132a7b (the commit in which camelot was introduced), but I still get the same "No module named 'ghostscript'" error in that case.

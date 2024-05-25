From: "Craftzman7" <Craftzman7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: exodus ("The requested URL returned error: 403")
Date: Sat, 25 May 2024 16:18:07 +0000
Message-ID: <313548.c2131323093@nixpkgs.nixlore.dev>
In-Reply-To: <313548@nixpkgs.nixlore.dev>
References: <313548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313548#issuecomment-2131323093
X-GitHub-Login: Craftzman7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after looking into this it seems to be user agent based blocking. After setting both my `wget` and `curl` user agents to a browser one the 403 disappeared. I'm not entirely sure we should go around masquerading as a browser though.

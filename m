From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Yewtube needs httpx less than 0.28
Date: Mon, 07 Apr 2025 15:28:19 +0000
Message-ID: <396811.c2783732540@nixpkgs.nixlore.dev>
In-Reply-To: <396811@nixpkgs.nixlore.dev>
References: <396811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396811#issuecomment-2783732540
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `proxy=self.proxy.get("https://")` would be more correct for httpx.post and httpx.get calls

From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox: make dropboxd outlive `dropbox-cli start`
Date: Sun, 07 Jan 2024 16:16:24 +0000
Message-ID: <277422.r1807833551@nixpkgs.nixlore.dev>
In-Reply-To: <277422@nixpkgs.nixlore.dev>
References: <277422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277422#pullrequestreview-1807833551
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I applied this patch and it fixed my issues with the dropbox daemon not starting via home-manager/systemd.

Reviewed-by: graham33 <graham33@users.noreply.github.com>

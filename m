From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: properly update all environment variables for session
Date: Mon, 29 Sep 2025 20:13:53 +0000
Message-ID: <419493.r3281635741@nixpkgs.nixlore.dev>
In-Reply-To: <419493@nixpkgs.nixlore.dev>
References: <419493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419493#pullrequestreview-3281635741
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested and works as expected. This fixes the xdg portal failing to open apps which was mentioned in #259641. This also means xdg.portal.xdgOpenUsePortal can now be used without breaking things.

This also fixes startup applications not working as expected, as they are handled by systemd. I think most users would expect startup apps to use the environment variables set by the DE.

Reviewed-by: michaelBelsanti <michaelBelsanti@users.noreply.github.com>

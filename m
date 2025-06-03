From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] yt-dlp: fix impersonation with curl-cffi
Date: Tue, 03 Jun 2025 05:40:36 +0000
Message-ID: <413385.c2933544346@nixpkgs.nixlore.dev>
In-Reply-To: <413385@nixpkgs.nixlore.dev>
References: <413385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413385#issuecomment-2933544346
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: #395466 has now been merged, which updates curl-cffi. However, updating curl-cffi but not curl-impersonate-chrome causes breakage for yt-dlp: it will return the error: "Impersonating chrome133a is not supported". Therefore, #395466 does not fix #402179.

My proposed PR fixes #402179 correctly.

From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: properly update all environment variables for session
Date: Mon, 29 Sep 2025 20:23:05 +0000
Message-ID: <419493.c3348913710@nixpkgs.nixlore.dev>
In-Reply-To: <419493@nixpkgs.nixlore.dev>
References: <419493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419493#issuecomment-3348913710
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the right place to fix it is upstream. Otherwise we'll be introducing exactly the same bug that caused it to be reverted upstream.

Missed this reply before approving. From what I understand, the upstream issue was caused by not having a fallback if dbus wasn't running, but in this patch we do. I think this should fix should be upstreamed, but is still worth patching in the meantime. The current behavior IMO causes very unexpected issues, like mentioned with the xdg portal and startup applications.

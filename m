From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen before calling g_module_open
Date: Tue, 31 Oct 2023 03:08:07 +0000
Message-ID: <264293.c1786367826@nixpkgs.nixlore.dev>
In-Reply-To: <264293@nixpkgs.nixlore.dev>
References: <264293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264293#issuecomment-1786367826
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah -- if the good and bad plugins are loaded (curlhhtp is in bad) and the libgstsoup.so can find libsoup-xx.so and glib-networking is not available https connections are not accessible so this change would appear as a regression to clients without glib-networking.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen before calling g_module_open
Date: Mon, 30 Oct 2023 21:52:08 +0000
Message-ID: <264293.c1786104527@nixpkgs.nixlore.dev>
In-Reply-To: <264293@nixpkgs.nixlore.dev>
References: <264293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264293#issuecomment-1786104527
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as due to libgstsoup.so dependency on glib-neworking which is not provided by this package this seems like it could have adverse effects for consumers that are using using the plugin that provides https support from the bad plugins, even if it is missing features such as seeking.

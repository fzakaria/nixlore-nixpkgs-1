From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Fri, 29 Dec 2023 11:36:51 +0000
Message-ID: <276408.c1871977520@nixpkgs.nixlore.dev>
In-Reply-To: <276408@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#issuecomment-1871977520
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all glib changes removed and leaf packages requiring TLS support will need to add in glib-networking.

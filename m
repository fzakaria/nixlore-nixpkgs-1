From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: use numpy 1.x
Date: Sat, 23 Nov 2024 16:20:13 +0000
Message-ID: <358375.c2495528784@nixpkgs.nixlore.dev>
In-Reply-To: <358375@nixpkgs.nixlore.dev>
References: <358375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358375#issuecomment-2495528784
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #358085 builds fine without this, I believe they have bumped numpy to v2 in 4.3.0.

But as discussed in the inline comments of above PR it might be viable to have a blender LTS package, where this patch here would be relevant.

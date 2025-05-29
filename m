From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Emscripten: node_modules fix, cache location fix.
Date: Thu, 29 May 2025 19:36:29 +0000
Message-ID: <411979.c2920390307@nixpkgs.nixlore.dev>
In-Reply-To: <411979@nixpkgs.nixlore.dev>
References: <411979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411979#issuecomment-2920390307
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks -- merging the upstream backports from #411251 first pending the next emscripten release. When I get a chance I'll try tweaking this patch based on @Technius's suggestions to see if we can remove the cp and chmod.

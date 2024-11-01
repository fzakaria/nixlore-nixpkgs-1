From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Fri, 01 Nov 2024 14:04:26 +0000
Message-ID: <294504.c2451928163@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2451928163
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be clear, the absence of `__structuredAttrs = true;` is sufficient to speed this up?
Which commit did you reproduce that on? Would like to have the same nixpkgs state when trying to reproduce it.

I must say, I guess I'll look into it because I really want to know how this could happen :upside_down_face:

From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Emscripten: node_modules fix, cache location fix.
Date: Thu, 29 May 2025 16:01:02 +0000
Message-ID: <411979.c2919864862@nixpkgs.nixlore.dev>
In-Reply-To: <411979@nixpkgs.nixlore.dev>
References: <411979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411979#issuecomment-2919864862
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a followup from #411251, @Technius these are related but not duplicative, right? This deals with an edge case to make EM_CACHE readable, whereas your PR is about the stdenv? Both appear fine to me but I want to make sure that the changes in #411251 wouldn't remove the need for the EM_CACHE changes here.

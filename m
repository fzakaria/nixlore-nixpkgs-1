From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yofi: fix build
Date: Sat, 05 Oct 2024 04:09:49 +0000
Message-ID: <344811.r2349482683@nixpkgs.nixlore.dev>
In-Reply-To: <344811@nixpkgs.nixlore.dev>
References: <344811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344811#pullrequestreview-2349482683
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ah didn't realize this was a patch from a fork; we probably shouldn't be using it then

https://github.com/l4l/yofi/commit/09901e75cbdf2147553ab888adde480e57baa0d1 would be a better candidate. I'd recommend continuing to pull it in as a patch though, since unstable versions can introduce issues we don't intend

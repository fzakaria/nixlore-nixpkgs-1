From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] callFunction: init
Date: Fri, 19 Jan 2024 21:30:39 +0000
Message-ID: <274179.c1901141569@nixpkgs.nixlore.dev>
In-Reply-To: <274179@nixpkgs.nixlore.dev>
References: <274179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179#issuecomment-1901141569
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but at the cost of:
- Some extra code on the callee sight
- Mistyped arguments no longer give you a helpful "did you mean ...", instead get the old "<blah> could not be found"

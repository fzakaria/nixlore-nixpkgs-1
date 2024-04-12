From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma6 seems to implicitly include ibus
Date: Fri, 12 Apr 2024 11:42:51 +0000
Message-ID: <303593.c2051599465@nixpkgs.nixlore.dev>
In-Reply-To: <303593@nixpkgs.nixlore.dev>
References: <303593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303593#issuecomment-2051599465
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then that's just something we'll have to keep in, at least for now. You could submit a PR making it optional, and overlay the package, but that will cause way too many rebuilds to be worth it.

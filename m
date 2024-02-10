From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink: set darwin badPlatforms
Date: Sat, 10 Feb 2024 19:13:29 +0000
Message-ID: <287801.c1937099268@nixpkgs.nixlore.dev>
In-Reply-To: <287801@nixpkgs.nixlore.dev>
References: <287801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287801#issuecomment-1937099268
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Added it.

Thanks, but that comment didn't add the kind of context I was looking for. After figuring out the situation myself, I'd say something like `Remove patch that is included in version 1.8.0 and now fails to apply.`.

(Alternative, the build fix could be done by reverting 49dce7182fe550d190b73ede64295c486c1b6763.)

From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forgejo: refactor to ease overriding
Date: Fri, 06 Sep 2024 14:37:18 +0000
Message-ID: <340059.c2334207226@nixpkgs.nixlore.dev>
In-Reply-To: <340059@nixpkgs.nixlore.dev>
References: <340059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340059#issuecomment-2334207226
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixfmt changes should not be included regardless.

Good to know. The contribution guidelines said to run `nixfmt`. 🤷

> I can assure you, what you are trying to accomplish is already possible with overrideAttrs, it's just very hacky.

Yep, hacky it is.

> Extra dependencies should be added to the service/environment

Good point, I didn't think of that 👍

From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pomegranate: 0.14.8 -> 1.1.0
Date: Wed, 12 Feb 2025 23:52:39 +0000
Message-ID: <381588.c2655106852@nixpkgs.nixlore.dev>
In-Reply-To: <381588@nixpkgs.nixlore.dev>
References: <381588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381588#issuecomment-2655106852
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `cnvkit` is the only consumer of `pomegranate` and it would be crippled by this update, I think we should postpone it until `cnvkit` catches up?

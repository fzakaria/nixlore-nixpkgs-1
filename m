From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.32.0 -> 0.33.0
Date: Sat, 12 Oct 2024 12:10:06 +0000
Message-ID: <341170.c2408541297@nixpkgs.nixlore.dev>
In-Reply-To: <341170@nixpkgs.nixlore.dev>
References: <341170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341170#issuecomment-2408541297
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would just leave it as it is in this case. I would expect that the attribute name without any version is always the latest. This will soon be the case for `buildGoModule` on master as well, as it is already the on staging. By pinning it to `buildGo123Module` we might forget about it when go 1.24 comes out.

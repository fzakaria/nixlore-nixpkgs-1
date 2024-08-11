From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 13:36:59 +0000
Message-ID: <324127.c2282764071@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2282764071
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe dynamic user might be a better fit

I think NixOS modules should always use a dynamic user if possible.
I assume in this case it's impossible because multiple services need access to the same data?

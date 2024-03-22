From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: use `makeBinaryWrapper`
Date: Fri, 22 Mar 2024 05:40:35 +0000
Message-ID: <297790.c2014395241@nixpkgs.nixlore.dev>
In-Reply-To: <297790@nixpkgs.nixlore.dev>
References: <297790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297790#issuecomment-2014395241
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They do almost the same things. But when it comes to Darwin, it's safer to use makeBinaryWrapper.

From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: add utils output
Date: Mon, 22 Apr 2024 18:27:50 +0000
Message-ID: <304492.c2070554667@nixpkgs.nixlore.dev>
In-Reply-To: <304492@nixpkgs.nixlore.dev>
References: <304492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304492#issuecomment-2070554667
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try symlinking from bin to your new output, but I'd recommend looking for more existing places where this sort of thing is done across nixpkgs.

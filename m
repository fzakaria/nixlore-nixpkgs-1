From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.granian: don't force a custom allocator
Date: Fri, 06 Jun 2025 07:18:36 +0000
Message-ID: <414234.c2948332457@nixpkgs.nixlore.dev>
In-Reply-To: <414234@nixpkgs.nixlore.dev>
References: <414234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414234#issuecomment-2948332457
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem isn't the build process, it's that Granian simply crashes if something uses the system allocator, then gets jemalloc'd.

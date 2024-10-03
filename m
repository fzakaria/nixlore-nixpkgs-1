From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: compile r-torch from source
Date: Thu, 03 Oct 2024 09:18:51 +0000
Message-ID: <344593.c2390925601@nixpkgs.nixlore.dev>
In-Reply-To: <344593@nixpkgs.nixlore.dev>
References: <344593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344593#issuecomment-2390925601
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see it is a GCC13 change, where some `std` headers are now required to be included explicitly.

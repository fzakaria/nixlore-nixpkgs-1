From: "kylecarbs" <kylecarbs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: use sri hash in updateScript
Date: Mon, 15 Apr 2024 15:59:17 +0000
Message-ID: <304314.c2057202000@nixpkgs.nixlore.dev>
In-Reply-To: <304314@nixpkgs.nixlore.dev>
References: <304314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304314#issuecomment-2057202000
X-GitHub-Login: kylecarbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj it's used to convert it to an SRI hash. I felt it was cleaner than nesting the commands.

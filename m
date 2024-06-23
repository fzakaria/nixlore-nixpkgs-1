From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: accept fixed-point function argument
Date: Sun, 23 Jun 2024 06:12:32 +0000
Message-ID: <321791.c2184621182@nixpkgs.nixlore.dev>
In-Reply-To: <321791@nixpkgs.nixlore.dev>
References: <321791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321791#issuecomment-2184621182
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did this because its good to have the option of using `finalAttrs` and because it makes `buildGoModule` consistent with what we are recommending elsewhere.

Changing packages that are using `rec` shows that it can be done without effecting outputs, but it isn't necessary so the second commit doesn't need to be merged.

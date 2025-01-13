From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailwindcss packaging will probably break with v4.0
Date: Mon, 13 Jan 2025 18:10:35 +0000
Message-ID: <373376.c2587855106@nixpkgs.nixlore.dev>
In-Reply-To: <373376@nixpkgs.nixlore.dev>
References: <373376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373376#issuecomment-2587855106
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see the bun error on aarch64-darwin you're seeing. But yes, on Linux we'll either need to patchelf or maybe revisit packaging from source.

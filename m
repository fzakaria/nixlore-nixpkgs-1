From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tailwindcss
Date: Fri, 25 Oct 2024 12:59:52 +0000
Message-ID: <351137.c2437715332@nixpkgs.nixlore.dev>
In-Reply-To: <351137@nixpkgs.nixlore.dev>
References: <351137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351137#issuecomment-2437715332
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tailwindcss` package is just a repacked upstream binary. It's not using nodejs from nixpkgs at all. Nor is there a `plugins` attribute to override.

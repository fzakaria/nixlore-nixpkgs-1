From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.stdenv: lift out of scope
Date: Sat, 04 Jan 2025 02:47:51 +0000
Message-ID: <370781.c2570018831@nixpkgs.nixlore.dev>
In-Reply-To: <370781@nixpkgs.nixlore.dev>
References: <370781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370781#issuecomment-2570018831
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still see warnings in the eval output but I can’t tell whether it’s from the base branch or what, and of course it’s hard to tell what attributes would be causing it. `rg 'qt6.*stdenv'` turns up nothing, so I’m stumped. Seems worth merging as it can’t make things worse, but we probably need to be ready to just back this stuff out if it doesn’t obviously fix things.

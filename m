From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.torchtnt-nightly: init at 2024.8.1
Date: Mon, 03 Feb 2025 17:13:01 +0000
Message-ID: <378943.c2631595205@nixpkgs.nixlore.dev>
In-Reply-To: <378943@nixpkgs.nixlore.dev>
References: <378943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378943#issuecomment-2631595205
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now why did you have to do that? Now we have two packages that provide `torchtnt` and since we propagate all dependencies to construct the `PYTHONPATH` we can only ever default to one of these and never mix.

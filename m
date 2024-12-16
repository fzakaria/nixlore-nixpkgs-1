From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nuget-to-nix` fails only via `fetch-deps` on certain .NET project
Date: Mon, 16 Dec 2024 15:22:17 +0000
Message-ID: <363497.c2545916780@nixpkgs.nixlore.dev>
In-Reply-To: <363497@nixpkgs.nixlore.dev>
References: <363497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363497#issuecomment-2545916780
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the question is: is it a good idea for the upstream projects to include nuget.org in their config, if they use it?

If so, then it's easy enough to opt-in and then nudge upstream to add it.  If there a good reason to instead defer to the user's config, then maybe we should consider adding it as a default.

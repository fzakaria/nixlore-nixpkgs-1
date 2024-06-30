From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] organicmaps: 2023.08.18-8 -> 2023.11.17-17
Date: Sun, 30 Jun 2024 22:41:19 +0000
Message-ID: <268129.c2198787260@nixpkgs.nixlore.dev>
In-Reply-To: <268129@nixpkgs.nixlore.dev>
References: <268129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268129#issuecomment-2198787260
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the issue with this commit was actually unrelated to the OpenGL one. I was thrown off by https://github.com/organicmaps/organicmaps/pull/5823, which causes an unrelated segfault and was only fixed with https://github.com/organicmaps/organicmaps/pull/7485, in a version with the OpenGL issue.

I'm still bisecting...

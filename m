From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: add version test
Date: Sun, 07 Jul 2024 14:40:18 +0000
Message-ID: <306146.r2161873793@nixpkgs.nixlore.dev>
In-Reply-To: <306146@nixpkgs.nixlore.dev>
References: <306146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306146#pullrequestreview-2161873793
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the benefit for adding `let...in`? Just add a reference for itself in function arguments.

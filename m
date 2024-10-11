From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 1.46.3 -> 2.0.0, deno_1: init at 1.46.3
Date: Fri, 11 Oct 2024 18:48:34 +0000
Message-ID: <347484.c2407956585@nixpkgs.nixlore.dev>
In-Reply-To: <347484@nixpkgs.nixlore.dev>
References: <347484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347484#issuecomment-2407956585
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only have two weeks left before the 24.11 freeze, and it sounds like they’re not going to be doing security updates, so I’m going to drop Deno 1 immediately.

In general we should not carry multiple versions of packages unless upstream plans to support them or there are severe compatibility problems, especially for packages where security is a concern. It’s not a good idea to introduce packages that will be removed soon after adding them.

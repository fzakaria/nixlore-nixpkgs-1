From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freebsd: Separate package set contents from construction
Date: Wed, 01 May 2024 14:33:16 +0000
Message-ID: <308138.c2088552801@nixpkgs.nixlore.dev>
In-Reply-To: <308138@nixpkgs.nixlore.dev>
References: <308138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308138#issuecomment-2088552801
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain why we want multiple versions?

@artemist and @rhelmot this one is for you.

I assume it is because you want to both support the last release, and work on the bleeding edge / dogfood things recently upstreamed. I am broadly deferential to that. We have multiple `linuxPackages` for the same reason.

But, all things equal, Nixpkgs does strive to have fewer not more versions of the same package. So there should be a clear answer here if we're going to do this :).

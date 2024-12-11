From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Wed, 11 Dec 2024 21:33:00 +0000
Message-ID: <347222.c2537237988@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2537237988
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that firefox forks cost a lot of resources to build and pop in and out of existence too quickly, so the members recently decided to be stricter with the requirements to accepting such a package. This package in particular uses even more resources than expected. It's a bummer, but infrastructure is not free.

I'm not a member though, so don't cite me on this.

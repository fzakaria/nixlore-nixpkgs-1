From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add `types.pathWith`
Date: Fri, 14 Feb 2025 05:25:10 +0000
Message-ID: <373287.c2658314750@nixpkgs.nixlore.dev>
In-Reply-To: <373287@nixpkgs.nixlore.dev>
References: <373287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373287#issuecomment-2658314750
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki, I've reworked this into a new, generic `types.pathWith` type. A few things:

- I've re-implemented a couple of our `path` types to use this. I didn't try touching our `package` type, let me know if I should.
- I don't know if/how to document this. Pointers appreciated.

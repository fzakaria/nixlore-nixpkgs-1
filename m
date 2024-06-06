From: "liamdiprose" <liamdiprose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: limited upkeep
Date: Thu, 06 Jun 2024 02:21:52 +0000
Message-ID: <317311.c2151297220@nixpkgs.nixlore.dev>
In-Reply-To: <317311@nixpkgs.nixlore.dev>
References: <317311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317311#issuecomment-2151297220
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj just hold up, I managed to get it to work when creating steps to reproduce. It might be failing to migrate the existing files.

Yeah, you're off the hook. I've narrowed it down to the PATH variable set in the systemd service. 

Thanks for this PR

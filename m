From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: 0.5.1.0 -> 9.6.2
Date: Thu, 13 Jun 2024 00:49:53 +0000
Message-ID: <317840.c2164152770@nixpkgs.nixlore.dev>
In-Reply-To: <317840@nixpkgs.nixlore.dev>
References: <317840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317840#issuecomment-2164152770
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `localRemoteSubmodule`

This submodule is now replaced with str since the number of protocol/combination has expanded a lot. Similar to `services.autossh.sessions.*.extraArguments`, where user specify the entire forward options instead of predefined submodule, seems to be a better approach imo for this situation.

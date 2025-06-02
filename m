From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox: 4.3.5 -> 4.3.6
Date: Mon, 02 Jun 2025 13:35:19 +0000
Message-ID: <405880.c2930761999@nixpkgs.nixlore.dev>
In-Reply-To: <405880@nixpkgs.nixlore.dev>
References: <405880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405880#issuecomment-2930761999
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4.3.0 has breaking changes, so it needs to be a separate package. Let's also wait for #401110 first.

Why does it have to be a separate package?

I learned in https://github.com/NixOS/nixpkgs/pull/406278, that plugins don't support multiple versions, so packaging multiple versions of netbox, but only a single version of each plugin is a bit pointless, right?

Why not revert back to a single `netbox` package? Those, who are on an older version and want to stay there, can always use 25.05, right?

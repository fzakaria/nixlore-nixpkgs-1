From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types: Include the suboptions of both types for either
Date: Sun, 14 Jan 2024 18:31:07 +0000
Message-ID: <280989.c1891032210@nixpkgs.nixlore.dev>
In-Reply-To: <280989@nixpkgs.nixlore.dev>
References: <280989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280989#issuecomment-1891032210
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual fails to build due to the newly exposed `tor` sub options that don't have documentation, but I'm not sure what documentation I could add to them, as I don't know `tor` options at all.

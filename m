From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc{6,7,8,9}: fix Darwin build failures on staging-next
Date: Mon, 22 Jul 2024 16:12:12 +0000
Message-ID: <329065.c2243329632@nixpkgs.nixlore.dev>
In-Reply-To: <329065@nixpkgs.nixlore.dev>
References: <329065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329065#issuecomment-2243329632
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest force push should fix the eval issues and also ensure only the affected versions are rebuilt. It’s not pretty, but it avoids rebuilding Linux and also the Darwin stuff that has already been built on staging-next.

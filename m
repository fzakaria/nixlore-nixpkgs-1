From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-ust: Migrate to by-name
Date: Sun, 06 Apr 2025 20:47:57 +0000
Message-ID: <396360.c2781651937@nixpkgs.nixlore.dev>
In-Reply-To: <396360@nixpkgs.nixlore.dev>
References: <396360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396360#issuecomment-2781651937
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So before, we had a generic builder for both versions. Now we have the same file copied twice (?). I'm not sure whether that's an improvement.

From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use binaryWrapper on darwin
Date: Tue, 06 May 2025 22:53:22 +0000
Message-ID: <404775.c2856392560@nixpkgs.nixlore.dev>
In-Reply-To: <404775@nixpkgs.nixlore.dev>
References: <404775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404775#issuecomment-2856392560
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah but I now recollect we've been here! We reverted back to shell wrapper in 31f0a8b6fae8c. Need to find a way to achieve this without breaking native hosts. Sigh.

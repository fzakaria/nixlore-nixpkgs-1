From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: wrap maintainers attribute to include team members
Date: Thu, 01 May 2025 06:40:32 +0000
Message-ID: <402991.c2844203989@nixpkgs.nixlore.dev>
In-Reply-To: <402991@nixpkgs.nixlore.dev>
References: <402991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402991#issuecomment-2844203989
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point, I feel like, meta.teams should and should only be a wrapper for meta.maintainers, so it doesn't break existing functionality.

adding a team to meta.teams, would add their members to meta.maintainers. This should maintain backwards compatibility and would be compatible with repology as it is.

CC @RossComputerGuy

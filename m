From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [24.11]: Backport scheduled workflows
Date: Sat, 01 Feb 2025 10:55:41 +0000
Message-ID: <378508.c2628903320@nixpkgs.nixlore.dev>
In-Reply-To: <378508@nixpkgs.nixlore.dev>
References: <378508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378508#issuecomment-2628903320
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check-cherry-picks fails because some of the commits were partly backported already, so many lines missing from the new diff for those.

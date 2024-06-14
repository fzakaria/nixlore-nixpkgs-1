From: "JoeDupuis" <JoeDupuis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rexml: 3.2.8 -> 3.3.0
Date: Fri, 14 Jun 2024 15:46:06 +0000
Message-ID: <319727.c2168303523@nixpkgs.nixlore.dev>
In-Reply-To: <319727@nixpkgs.nixlore.dev>
References: <319727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319727#issuecomment-2168303523
X-GitHub-Login: JoeDupuis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't pick up the issue on the first upgrade, because the gemspec dependency resolution only runs through bundler. I tested the previous update by loading REXML in irb, but it was not sufficient as it doesn't run dependency resolution. 

This one fixes the dependency issue.

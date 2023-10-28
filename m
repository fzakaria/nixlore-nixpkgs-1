From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add hotlinks to package and module reviewing guides, minor touchups
Date: Sat, 28 Oct 2023 18:11:00 +0000
Message-ID: <263575.c1783887807@nixpkgs.nixlore.dev>
In-Reply-To: <263575@nixpkgs.nixlore.dev>
References: <263575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263575#issuecomment-1783887807
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cleaned it up and pushed it as `tests.nixpkgs-check-readme-links`. I believe the way i phrase the `src` linkTree should avoids both any uneccesary rebuild, and globbing all of nixpkgs

@ofborg build tests.nixpkgs-check-readme-links

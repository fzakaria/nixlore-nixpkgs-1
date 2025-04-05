From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinymist: remove unused deps
Date: Sat, 05 Apr 2025 10:40:45 +0000
Message-ID: <396283.r2744860030@nixpkgs.nixlore.dev>
In-Reply-To: <396283@nixpkgs.nixlore.dev>
References: <396283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396283#pullrequestreview-2744860030
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

I wonder though, can this tool tell if we include a dependency so that the one eventually vendored in the package itself is not used?
In this case, would the dependency be tagged as "unused"?

cc @LordGrimmauld

Reviewed-by: GaetanLepage <GaetanLepage@users.noreply.github.com>

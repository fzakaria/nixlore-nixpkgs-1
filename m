From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sourcehut,sourcehut.*,nixosTests.sourcehut: drop
Date: Sun, 15 Jun 2025 19:21:56 +0000
Message-ID: <417025.rc2148804211@nixpkgs.nixlore.dev>
In-Reply-To: <417025.patch.3a0327705878@nixpkgs.nixlore.dev>
References: <417025@nixpkgs.nixlore.dev> <417025.patch.3a0327705878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417025#discussion_r2148804211
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
> @@ -1070,18 +1070,6 @@
>    "module-services-taskserver-manual-ca-management": [
>      "index.html#module-services-taskserver-manual-ca-management"
>    ],
> -  "module-services-sourcehut": [
> -    "index.html#module-services-sourcehut"

Please don't simply delete the references but redirect them to an anchor in the release notes. Otherwise there's no way for people who aren't on GitHub and follow some existing link to this documentation (e.g. from a forum or bookmark) to figure out what's happened.

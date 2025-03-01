From: "RaySlash" <RaySlash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmff2: 0.82 -> 0.82-unstable-2025-02-03
Date: Sat, 01 Mar 2025 06:30:51 +0000
Message-ID: <380244.c2692012180@nixpkgs.nixlore.dev>
In-Reply-To: <380244@nixpkgs.nixlore.dev>
References: <380244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380244#issuecomment-2692012180
X-GitHub-Login: RaySlash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the version schema, please view https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

Thank you. Just updated the version scheme according to the guidelines.

> For the updater, I assumed you wanted automatic updates from the source repo by r-ryantm. For this to happen, setting `passthru.updateScript = unstableGitUpdater { };` is a good start, perhaps some more flags are needed

Interesting, I added the line without any flags. I was not able to get much info regarding `unstableGitUpdater` as the docs for `nixpkgs-update` do not really mention it. I believe it is good as it is for now and can see if the update fails from logs for r-ryantm.

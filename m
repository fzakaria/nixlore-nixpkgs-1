From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpvScripts: handle nested attrsets
Date: Thu, 28 Nov 2024 00:18:12 +0000
Message-ID: <359625.r2466115177@nixpkgs.nixlore.dev>
In-Reply-To: <359625@nixpkgs.nixlore.dev>
References: <359625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359625#pullrequestreview-2466115177
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

verified that when applied to !347323 `mpvScripts.mpv-image-viewer.detect-image.passthru.tests.scriptName-is-valid` now exists (and passes).

tangential to this PR: mpv scripts could benefit from switching over to the same `lib.filesystem.packagesFromDirectoryRecursive` infrastructure used by `pkgs/by-name`. i see a lot of merge conflicts around the `callPackage`s as we add new scripts, which that could clear up.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>

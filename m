From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel cannot be used for remote builds
Date: Mon, 18 Dec 2023 08:48:04 +0000
Message-ID: <265040.c1859821303@nixpkgs.nixlore.dev>
In-Reply-To: <265040@nixpkgs.nixlore.dev>
References: <265040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265040#issuecomment-1859821303
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we also remove the related patch here -> https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/build-managers/bazel/bazel_6/actions_path.patch?rgh-link-date=2023-11-02T15%3A26%3A07Z, or is it still needed for some reason ?

To the best of my understanding, it should be sufficient to use a prepared bash (with tools in the PATH) and remove the patch you mentioned. Probably still a good idea to test this in practice!

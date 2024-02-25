From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firefox-devedition-unwrapped
Date: Sun, 25 Feb 2024 11:10:02 +0000
Message-ID: <291179.c1962896875@nixpkgs.nixlore.dev>
In-Reply-To: <291179@nixpkgs.nixlore.dev>
References: <291179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291179#issuecomment-1962896875
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're [fixed](https://hydra.nixos.org/build/250782083) now, just need to wait for this [PR](https://nixpk.gs/pr-tracker.html?pr=291224) to flow downstream. The PR is entirely unrelated, but the merge somehow triggered a successful rebuild for `firefox-devedition-unwrapped`, not sure how this works.

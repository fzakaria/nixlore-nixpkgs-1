From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add openssh as input and fix path to the ssh(1) executable
Date: Wed, 20 Mar 2024 06:04:02 +0000
Message-ID: <297154.r1947996264@nixpkgs.nixlore.dev>
In-Reply-To: <297154@nixpkgs.nixlore.dev>
References: <297154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297154#pullrequestreview-1947996264
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great find @omar-polo!!

Happy to report that the proposed changes work and indeed use ssh from nixpkgs on my aarch64-darwin machine, even though macOS provides ssh at the got hard-coded path `/usr/bin/ssh`.

Unfortunately I do not have a clear answer regarding your question about whether `openssh` should be added to `buildInputs` (or maybe `propagatedBuildInputs`?) or not.

@vcunat, @wegank as folks who have contributed/committed to the `got` or `openssh` package could you provide some guidance here or involve folks you think would be able to offer advice?

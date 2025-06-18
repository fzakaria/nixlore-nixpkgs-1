From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust: support multiple git dependencies with the same version
Date: Wed, 18 Jun 2025 16:12:47 +0000
Message-ID: <417900.c2984879252@nixpkgs.nixlore.dev>
In-Reply-To: <417900@nixpkgs.nixlore.dev>
References: <417900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417900#issuecomment-2984879252
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By this I mean that the package resolution actually uses both directories, instead of just one of the two.

No, I did not test this. It did fix the build of the package I was trying, but it probably would work anyway whatever directory it picked, so maybe that's a false positive. Your fix seems much more extensive, so maybe it's best to just close this PR.

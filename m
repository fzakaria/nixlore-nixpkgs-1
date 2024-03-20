From: "tzx" <tzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document name binding for buildPythonPackage
Date: Wed, 20 Mar 2024 05:12:35 +0000
Message-ID: <297347.c2008670822@nixpkgs.nixlore.dev>
In-Reply-To: <297347@nixpkgs.nixlore.dev>
References: <297347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297347#issuecomment-2008670822
X-GitHub-Login: tzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I understand that. I personally would like it to point to name binding since I know it would use mkPythonDerivation. But if maintainers disagree, I will close this PR.

My confusion was how `buildPythonPackage` is being made in that file, so I had to grep for how that is using `mkPythonDerivation`.

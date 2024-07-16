From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use the API tarball endpoint for `private`
Date: Tue, 16 Jul 2024 13:59:25 +0000
Message-ID: <321484.c2230966518@nixpkgs.nixlore.dev>
In-Reply-To: <321484@nixpkgs.nixlore.dev>
References: <321484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321484#issuecomment-2230966518
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub Support have now confirmed the current behaviour is expected and won't be fixed; the fact that classic access tokens provided access to the archive tarballs under github.com rather than api.github.com was "incidental rather than intentional".

That means this isn't a workaround but a required fix for fine-grained access tokens to work in this scenario.

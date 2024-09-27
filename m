From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.{sf, terra, vapour}: fix builds on darwin
Date: Fri, 27 Sep 2024 21:50:39 +0000
Message-ID: <344498.r2334701617@nixpkgs.nixlore.dev>
In-Reply-To: <344498@nixpkgs.nixlore.dev>
References: <344498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344498#pullrequestreview-2334701617
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is working around an issue with pkg-config including the Requires.private dependencies. It would be better to work out the issue with pkg-config rather than avoiding pkg-config by directly specifying the dependency, as this issue may affect other packages.

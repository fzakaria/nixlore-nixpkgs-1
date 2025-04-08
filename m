From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Tue, 08 Apr 2025 20:16:08 +0000
Message-ID: <355847.c2787560189@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2787560189
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eval fails in [#396950](https://github.com/NixOS/nixpkgs/pull/396950) because of [missing githubId](https://github.com/NixOS/nixpkgs/actions/runs/14341203518/job/40200924735?pr=396950#step:9:167), but I checked the package's maintainers and it seems fine, so I'm not sure what's the issue.

Most likely not a CI issue, but rather a problem with an existing `meta.maintainer` attribute (which was fixed in that PR). See https://github.com/NixOS/nixpkgs/pull/396950#discussion_r2033952596.

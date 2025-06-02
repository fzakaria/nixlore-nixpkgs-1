From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enhance(chore): call to action in templates
Date: Mon, 02 Jun 2025 00:53:41 +0000
Message-ID: <412999.r2886358715@nixpkgs.nixlore.dev>
In-Reply-To: <412999@nixpkgs.nixlore.dev>
References: <412999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412999#pullrequestreview-2886358715
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, but this PR is a regression over the status quo of issue templates. Please take a look at the [documentation for YAML forms](https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/syntax-for-githubs-form-schema#markdown): all `markdown` fields are not visible in the final issue, so the only thing accomplished here was to hide the issue prioritisation message.

Additionally, please review our [Commit Conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) when publishing pull requests. We do not use the chore/enhancement/feat commit type system.

From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Mon, 13 Jan 2025 23:45:49 +0000
Message-ID: <368656.c2588467824@nixpkgs.nixlore.dev>
In-Reply-To: <368656@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#issuecomment-2588467824
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some immediately visible issues: (This list will be updated as new issues pop up)
- Update request needs an Additional Context field. (Might be a good idea to add that field to all templates) (#373581)
- The blank template is missing the `Add a 👍 reaction to pull requests you find important.` message.
- Maybe we should add some documentation to let experienced maintainers know they can skip the issue forms by using the blank template?
- The capitalisation of "module" in "NixOS Module" is inconsistent.
- The package request template has two `0.*` labels.

I'll open a PR for the issues above as soon as the Security Team clarifies their needs in #177654, so we can also add the security template all in one go.

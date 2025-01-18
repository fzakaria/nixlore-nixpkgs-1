From: "citriqa" <citriqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzupdate: make enabled module actually be enabled
Date: Sat, 18 Jan 2025 21:12:45 +0000
Message-ID: <361373.c2599964099@nixpkgs.nixlore.dev>
In-Reply-To: <361373@nixpkgs.nixlore.dev>
References: <361373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361373#issuecomment-2599964099
X-GitHub-Login: citriqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, when making changes such as this you will want to rebase and alter existing commits instead of adding another commit, as this keeps the commit history of the project clean once merged and makes it much easier for everyone else to work with after the fact. Rebasing will also allow you to change commit messages in addition to the commit contents. Specifically, you will want to look up how to do _interactive_ rebasing using Git.
In the context of a pull request to a collaborative open source project, the commit history is part of your contribution and functions as documentation, meaning it should receive the same level of care as the code itself instead of reflecting the history of how you arrived at the final set of changes contained within the PR.

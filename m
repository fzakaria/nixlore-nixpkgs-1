From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mark: 9.1.4 -> 9.12.0
Date: Fri, 07 Jun 2024 23:58:30 +0000
Message-ID: <317052.c2155706743@nixpkgs.nixlore.dev>
In-Reply-To: <317052@nixpkgs.nixlore.dev>
References: <317052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317052#issuecomment-2155706743
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to deselect the chrome-dependent tests?

Yes, that would be possible. I asked what the preferred approach would be in the original comment:

> The tests failed for me because they depend on google-chrome, which I do not have installed, and had no interest in running. I'm going to naively assume that they pass, because they do in the upstream source and the tool works. These seem to have entered upstream's tree in 9.2.0, the first version after the currently committed version in nixpkgs. Should I include google-chrome as a build dependency, or patch out those tests?

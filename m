From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI for commit title guidelines adherence
Date: Mon, 08 Apr 2024 10:46:55 +0000
Message-ID: <281573.c2042430029@nixpkgs.nixlore.dev>
In-Reply-To: <281573@nixpkgs.nixlore.dev>
References: <281573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281573#issuecomment-2042430029
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to point out that CI has to get the logic for the commit messages from somewhere and if CI were pulling from a maintainers script in the nixpkgs repo itself, you may get a scenario where CI passes in the PR but noisily fails outside of it when the logic behind the CI is updated.

This is not a case that could happen in my proposal as only commits the PR adds atop of the target branch would be checked for conformance.

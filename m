From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: init at 2.1.0
Date: Thu, 04 Apr 2024 09:46:23 +0000
Message-ID: <296350.c2036710142@nixpkgs.nixlore.dev>
In-Reply-To: <296350@nixpkgs.nixlore.dev>
References: <296350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296350#issuecomment-2036710142
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for sharing it with me! The above two commits are not just a typo and modifying the spec. Therefore, I want to keep the split state.

This is required in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions:

> Create a commit for each logical unit.

All commits made before the PR containing the new package is merged, should be considered part of the commit adding a package. Therefore, please squash these commits into `komac: init at 2.1.0`.

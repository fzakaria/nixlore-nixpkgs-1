From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use the API tarball endpoint for `private`
Date: Fri, 21 Jun 2024 11:27:36 +0000
Message-ID: <321484.c2182567928@nixpkgs.nixlore.dev>
In-Reply-To: <321484@nixpkgs.nixlore.dev>
References: <321484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321484#issuecomment-2182567928
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Significantly, the new URLs are based on the GitHub API documentation at <https://docs.github.com/en/rest/repos/contents?apiVersion=2022-11-28#download-a-repository-archive-tar> and <https://docs.github.com/en/enterprise-server@3.13/rest/repos/contents?apiVersion=2022-11-28#download-a-repository-archive-tar>, and I've tested the behaviour with my own repositories on GitHub, but I don't have access to a GitHub Enterprise instance to be able to confirm things work as expected there.

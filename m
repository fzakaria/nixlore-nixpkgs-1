From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unimatrix: init at unstable-2023-04-25
Date: Thu, 09 Nov 2023 11:33:43 +0000
Message-ID: <264716.c1803662615@nixpkgs.nixlore.dev>
In-Reply-To: <264716@nixpkgs.nixlore.dev>
References: <264716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264716#issuecomment-1803662615
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robert-manchester is right; `leaveDotGit` should be avoided. Here's a discourse post discussing:

<https://discourse.nixos.org/t/including-git-directory-in-build-environment/19204>

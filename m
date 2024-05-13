From: "guillaumematheron" <guillaumematheron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jailer: init at 16.1.4
Date: Mon, 13 May 2024 13:52:21 +0000
Message-ID: <311371.c2107638325@nixpkgs.nixlore.dev>
In-Reply-To: <311371@nixpkgs.nixlore.dev>
References: <311371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311371#issuecomment-2107638325
X-GitHub-Login: guillaumematheron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the build use information from `.git` that requires us to use `fetchgit`? If not, fetchFromGitHub` might be better as it is usually faster and a smaller download

Indeed, fetchFromGithub should work here. I updated the PR

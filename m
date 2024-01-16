From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix transitive dependencies
Date: Tue, 16 Jan 2024 09:19:38 +0000
Message-ID: <281213.c1893350666@nixpkgs.nixlore.dev>
In-Reply-To: <281213@nixpkgs.nixlore.dev>
References: <281213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281213#issuecomment-1893350666
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katexochen
I believe this commit might be the source of the build failure for the `azure-cli` and a lots of other python modules/packages : https://github.com/NixOS/nixpkgs/commit/9490738be7b6a33844e4faf192f168bb755539e6 (source : https://github.com/NixOS/nixpkgs/issues/281164#issuecomment-1892754362)

From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Thu, 14 Mar 2024 22:11:55 +0000
Message-ID: <294347.c1998566981@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-1998566981
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi note that `meta.repository` does not default to `meta.homepage`, it defaults to `src.meta.homepage`, which is automatically set by fetchers such as `fetchFromGitHub` to point to the source repository.

setting `meta.homepage` will not affect `meta.repository`

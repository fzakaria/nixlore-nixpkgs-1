From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Tue, 19 Mar 2024 16:41:40 +0000
Message-ID: <294347.r1946810728@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#pullrequestreview-1946810728
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chances are, that with the introduction of `repository`, the `homepage` field will lead to more end-user facing documentation, which is totally fine.

But if the repository URL is now auto-computed, that means there is no actual link in the package definition to follow, which is a downgrade for the development experience.

Note that this will be the third URL in `meta`: `homepage`, `downloadPage` and now `repository`. I wonder specifically about the redundancy between `downloadPage` and `repository`.

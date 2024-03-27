From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vzic: init at 0-unstable-2024-06-04
Date: Wed, 27 Mar 2024 06:47:36 +0000
Message-ID: <299093.r1962442070@nixpkgs.nixlore.dev>
In-Reply-To: <299093@nixpkgs.nixlore.dev>
References: <299093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299093#pullrequestreview-1962442070
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I saw that the license attribute was not defined, checked the repository, didn't find any license file. Looked into the [pkgs readme](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), because I wasn't sure about it. Here was it's says:

> `meta.license` must be set and match the upstream license.
If there is no upstream license, `meta.license` should default to `lib.licenses.unfree`.
If in doubt, try to contact the upstream developers for clarification.

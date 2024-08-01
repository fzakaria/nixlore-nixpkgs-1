From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cobang: add support for aarch64-linux
Date: Thu, 01 Aug 2024 23:28:27 +0000
Message-ID: <326368.c2264199882@nixpkgs.nixlore.dev>
In-Reply-To: <326368@nixpkgs.nixlore.dev>
References: <326368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326368#issuecomment-2264199882
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On commit message:

Things I'd do differently:
- Avoid special characters such as ``. We never know how this could affect something.
- Keep comment objective and concise. For example:
  - cobang: add aarch64-linux platform
  - cobang: add dvaerum as maintainer

This is not stopping this PR from being merged. I'm waiting CI atm.

From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {ftjam,jam}: migrate to by-name
Date: Mon, 23 Sep 2024 20:40:11 +0000
Message-ID: <343849.r2323265974@nixpkgs.nixlore.dev>
In-Reply-To: <343849@nixpkgs.nixlore.dev>
References: <343849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343849#pullrequestreview-2323265974
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

At a glance this seems fine to me. Since it's a build system I expect that successfully building the downstream packages is probably enough validation.

A general question: these used to have more unified build rules since both packages are fairly similar (`mkJam` in the old tree). Is there no good way to do that with the new by-name packages?

Reviewed-by: impl <impl@users.noreply.github.com>

From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.entropy: build with js backend
Date: Wed, 21 Aug 2024 14:30:44 +0000
Message-ID: <336209.c2302197044@nixpkgs.nixlore.dev>
In-Reply-To: <336209@nixpkgs.nixlore.dev>
References: <336209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336209#issuecomment-2302197044
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so I suspect it's something specific to the js backend.

Oh yea this would not be surprising to me. Especially because there has been a lot of churn of these `ifdef` predicates. Is there an issue open to track this?

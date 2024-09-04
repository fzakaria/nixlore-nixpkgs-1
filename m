From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zutty: init at 0.16-unstable-2024-08-18
Date: Wed, 04 Sep 2024 07:06:41 +0000
Message-ID: <336255.c2328080320@nixpkgs.nixlore.dev>
In-Reply-To: <336255@nixpkgs.nixlore.dev>
References: <336255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336255#issuecomment-2328080320
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofBorg has okay'ed everything except "zutty.passthru.tests on aarch64-darwin" which will be skipped (darwin is [not supported](https://github.com/NixOS/nixpkgs/pull/336255/files#diff-f74a8bad5debfaeb697a41681939b9ebe6704d885dbe7297a3449b4551d13b12R49)). 

@s0me1newithhand7s This looks good to me now. Could you have a look into this, please?

@wegank You had checked https://github.com/NixOS/nixpkgs/pull/257156 so could you maybe approve & merge here? I think the other PR could then be closed.

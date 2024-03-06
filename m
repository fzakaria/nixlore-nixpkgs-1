From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_9: init at 9.0.0-preview.1
Date: Wed, 06 Mar 2024 16:52:02 +0000
Message-ID: <290636.r1920314441@nixpkgs.nixlore.dev>
In-Reply-To: <290636@nixpkgs.nixlore.dev>
References: <290636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290636#pullrequestreview-1920314441
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, code is okay and have done the following tests successfully:
- [x] Built and ran app with binary sdk;
- [x] Ran binary built app with binary runtime;
- [x] Ran binary built app with source-built runtime;
- [x] Built and ran app with source-built sdk;
- [x] Ran source-built app with source-built runtime;
- [x] Ran source-built app with binary runtime;

Reviewed-by: GGG-KILLER <GGG-KILLER@users.noreply.github.com>

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlify-cli: 12.2.4 -> 17.37.1, migrate to buildNpmPackage
Date: Thu, 14 Nov 2024 17:51:56 +0000
Message-ID: <350891.r2436817150@nixpkgs.nixlore.dev>
In-Reply-To: <350891@nixpkgs.nixlore.dev>
References: <350891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350891#pullrequestreview-2436817150
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Amazing!
I've tried before, without success: https://github.com/NixOS/nixpkgs/pull/336530

Tested:
- :heavy_check_mark: `tests.test` attribute
  - :heavy_check_mark:  x86_64-linux
  - :x: aarch64-darwin
    - :heavy_check_mark: run `netlify dev` by hand
- :heavy_check_mark: push a preview deployment

I haven't managed to debug the darwin test failure, so a manual test will have to do, because this package is in dire need of an update.

Reviewed-by: roberth <roberth@users.noreply.github.com>

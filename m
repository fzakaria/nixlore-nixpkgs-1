From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp_202401: init at 20240116.0
Date: Fri, 26 Jan 2024 22:20:21 +0000
Message-ID: <283956.c1912771041@nixpkgs.nixlore.dev>
In-Reply-To: <283956@nixpkgs.nixlore.dev>
References: <283956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283956#issuecomment-1912771041
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you wanted to expedite this, you could cherry-pick [2dd67a8](https://github.com/NixOS/nixpkgs/commit/2dd67a80d8bc7a2881ec1e81faa33dac22357312) to a PR against master...

This is exactly what I had done until 10 minutes ago haha !
I thought that @SuperSandro2000 was suggesting to directly target `staging`.

@jonringer what about adding `abseil-cpp_202401` in `master` right now and creating a separate PR targeting `staging` to do `abseil-cpp = abseil-cpp_202401` ?

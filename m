From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage, buildPythonApplication: make doCheck default less confusing
Date: Sat, 04 May 2024 18:00:18 +0000
Message-ID: <308377.c2094328251@nixpkgs.nixlore.dev>
In-Reply-To: <308377@nixpkgs.nixlore.dev>
References: <308377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308377#issuecomment-2094328251
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the change that broke/changed the old default of `false` to `true`:  https://github.com/NixOS/nixpkgs/commit/f7e28bf5d8181926e600a222cb70180519d09726

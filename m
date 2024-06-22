From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.45.4 -> 1.46.1
Date: Sat, 22 Jun 2024 21:48:00 +0000
Message-ID: <321644.r2133943579@nixpkgs.nixlore.dev>
In-Reply-To: <321644@nixpkgs.nixlore.dev>
References: <321644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321644#pullrequestreview-2133943579
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on:
  - `x86_64-linux`
    - `withCloudUi = true`
    - `withCups = false`
  - `x86_64-linux`
    - `withCloudUi = false`
    - `withCups = false`
  - `aarch64-linux`
    - `withCloudUi = false`
    - `withCups = false`
  - `aarch64-linux`
    - `withCloudUi = false`
    - `withCups = true`

Reviewed-by: rhoriguchi <rhoriguchi@users.noreply.github.com>

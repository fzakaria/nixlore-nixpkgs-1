From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib60870: fix darwin build
Date: Sat, 08 Mar 2025 08:39:58 +0000
Message-ID: <388083.r2669051120@nixpkgs.nixlore.dev>
In-Reply-To: <388083@nixpkgs.nixlore.dev>
References: <388083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388083#pullrequestreview-2669051120
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Context: macOS doesn't provide `librt`, but some of its functions are provided by other system libraries.

Reviewed-by: Aleksanaa <Aleksanaa@users.noreply.github.com>

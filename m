From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Fri, 08 Aug 2025 04:15:55 +0000
Message-ID: <399610.c3166509569@nixpkgs.nixlore.dev>
In-Reply-To: <399610@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#issuecomment-3166509569
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `electron` from nixpkgs to significantly reduce package size and also make it available for more platforms. However it cannot build on darwin because `dpkg` is marked broken (https://github.com/NixOS/nixpkgs/pull/370245#discussion_r2126471012).

The original software is distributed with Electron 34.1.1, but it seems to run perfectly with Electron 37 (current version of `electron` packaged in nixpkgs) too.

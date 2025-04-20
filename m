From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: apple-sdk_14 -> apple-sdk_15 starting with version 138
Date: Sun, 20 Apr 2025 20:43:55 +0000
Message-ID: <400163.c2817332908@nixpkgs.nixlore.dev>
In-Reply-To: <400163@nixpkgs.nixlore.dev>
References: <400163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400163#issuecomment-2817332908
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just changing it to version check for changing SDK, keeps rebuilds down for other versions and fixes new versions.

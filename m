From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.177.11 -> 0.178.5
Date: Thu, 20 Mar 2025 19:45:48 +0000
Message-ID: <391630.c2741503152@nixpkgs.nixlore.dev>
In-Reply-To: <391630@nixpkgs.nixlore.dev>
References: <391630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391630#issuecomment-2741503152
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the `0001-generate-licenses.patch` can be replaced by setting `env.ALLOW_MISSING_LICENSES = true;`. The upstream script [has seen some changes](https://github.com/zed-industries/zed/blob/main/script/generate-licenses#L21-L34).

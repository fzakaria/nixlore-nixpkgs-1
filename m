From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix read out of range on aarch64 16k pages builds
Date: Sun, 22 Dec 2024 12:33:51 +0000
Message-ID: <365364.c2558441226@nixpkgs.nixlore.dev>
In-Reply-To: <365364@nixpkgs.nixlore.dev>
References: <365364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365364#issuecomment-2558441226
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, unless patched by their respective upstream, this problem affects all chromium based browsers. As far as nixpkgs goes only chromium and ungoogled-chromium are built from source. Google Chrome for example couldn't be patched because its proprietary

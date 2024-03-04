From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynvml: remove dependency on cudatoolkit
Date: Mon, 04 Mar 2024 04:51:07 +0000
Message-ID: <293036.c1975718708@nixpkgs.nixlore.dev>
In-Reply-To: <293036@nixpkgs.nixlore.dev>
References: <293036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293036#issuecomment-1975718708
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `cudatoolkit` `pynvml.nvmlInit()` throws an error due to missing `libnvidia-ml.so.1`, so I think the proposed change doesn't make sense.

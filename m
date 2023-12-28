From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edfbrowser: init at 2.05
Date: Thu, 28 Dec 2023 16:51:22 +0000
Message-ID: <277155.c1871339195@nixpkgs.nixlore.dev>
In-Reply-To: <277155@nixpkgs.nixlore.dev>
References: <277155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277155#issuecomment-1871339195
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please add the new program to `pkgs/by-name`?

`pkgs/by-name` cannot be used for qt5 packages using `qt5.callPackage`.
Changing the package definition to work with the top-level `callPackage` would reduce overridability.

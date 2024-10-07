From: "barrbrain" <barrbrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Input-leap wayland support
Date: Mon, 07 Oct 2024 01:06:03 +0000
Message-ID: <341425.c2395703355@nixpkgs.nixlore.dev>
In-Reply-To: <341425@nixpkgs.nixlore.dev>
References: <341425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341425#issuecomment-2395703355
X-GitHub-Login: barrbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, [input-leap v3.0.0](https://github.com/input-leap/input-leap/releases/tag/v3.0.0) has been released. So it might be worth including that in this PR. Note that since https://github.com/input-leap/input-leap/pull/1959 was merged, `qt5compat` is no longer required.

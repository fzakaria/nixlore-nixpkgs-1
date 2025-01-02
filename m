From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: fix strictDeps build
Date: Thu, 02 Jan 2025 20:21:48 +0000
Message-ID: <370303.c2568325802@nixpkgs.nixlore.dev>
In-Reply-To: <370303@nixpkgs.nixlore.dev>
References: <370303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370303#issuecomment-2568325802
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for noticing, fixed. In most other packages, `gtest` is required in both native and regular inputs.

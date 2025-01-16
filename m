From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib: fix cross-compilation
Date: Thu, 16 Jan 2025 01:08:52 +0000
Message-ID: <374150.c2594255937@nixpkgs.nixlore.dev>
In-Reply-To: <374150@nixpkgs.nixlore.dev>
References: <374150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374150#issuecomment-2594255937
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fixed. There was an impurity because of `emulatedSystems`. Should work now.

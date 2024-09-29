From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cmake Error as BuildInputs
Date: Sun, 29 Sep 2024 10:09:05 +0000
Message-ID: <344336.c2381295133@nixpkgs.nixlore.dev>
In-Reply-To: <344336@nixpkgs.nixlore.dev>
References: <344336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344336#issuecomment-2381295133
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended behavior as [passing `cmake` to `nativeInputs` overrides the default `configurePhase`](https://ryantm.github.io/nixpkgs/hooks/cmake/#cmake).

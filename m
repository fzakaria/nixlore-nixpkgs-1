From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtmultimedia: fix build on darwin
Date: Wed, 22 May 2024 10:50:56 +0000
Message-ID: <313637.c2124495131@nixpkgs.nixlore.dev>
In-Reply-To: <313637@nixpkgs.nixlore.dev>
References: <313637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313637#issuecomment-2124495131
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this an upstream patch? Maybe we should submit it if not?

No. Qt 6 doesn't support (building with) macOS 11 SDK. It only supports macOS 13+ SDK.

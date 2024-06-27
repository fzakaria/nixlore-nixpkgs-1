From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: 2.5.1 -> 3.0.0
Date: Thu, 27 Jun 2024 08:53:36 +0000
Message-ID: <321380.r2144698112@nixpkgs.nixlore.dev>
In-Reply-To: <321380@nixpkgs.nixlore.dev>
References: <321380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321380#pullrequestreview-2144698112
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should also add `sourceProvenance = with sourceTypes; [ binaryNativeCode ];` in the meta section ( I cannot comment there ).

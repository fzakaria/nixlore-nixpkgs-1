From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.7 -> 0.5.11
Date: Thu, 20 Feb 2025 21:19:50 +0000
Message-ID: <383387.c2672708381@nixpkgs.nixlore.dev>
In-Reply-To: <383387@nixpkgs.nixlore.dev>
References: <383387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383387#issuecomment-2672708381
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it is worth complicating this package with cross compilation. Natively the package builds fine.

The proper thing to do (if we ever wanted cross compilation in the future) would be to leverage `cmakeFlags` and especially `makeCMakeFlags` function somehow to do the magic for us.

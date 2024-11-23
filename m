From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Sat, 23 Nov 2024 07:35:52 +0000
Message-ID: <357113.c2495384224@nixpkgs.nixlore.dev>
In-Reply-To: <357113@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#issuecomment-2495384224
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. Have you considered the [suggestion I've made just above](https://github.com/NixOS/nixpkgs/pull/357113#issuecomment-2495368240) then? What about splitting the outputs? Because of the ordering choice I'm making, by default you would only get the binaries.

We retain the single binary output, they don't bring in python, and we keep the original maturin build?

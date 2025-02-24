From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maim: use std=c++17 to build
Date: Mon, 24 Feb 2025 12:03:23 +0000
Message-ID: <384652.c2678218449@nixpkgs.nixlore.dev>
In-Reply-To: <384652@nixpkgs.nixlore.dev>
References: <384652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384652#issuecomment-2678218449
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream explicitly sets the C++ Standard: https://github.com/naelstrof/maim/blob/36a56dd7ea1888f99f237e5d79d0887efd40aaa3/CMakeLists.txt#L41. This should be patched and best proposed as a fix upstream.

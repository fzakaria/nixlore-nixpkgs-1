From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/packages/opengl: clarify that `LD_LIBRARY_PATH` should not include `libglvnd`
Date: Fri, 19 Jul 2024 19:27:58 +0000
Message-ID: <328498.c2239980158@nixpkgs.nixlore.dev>
In-Reply-To: <328498@nixpkgs.nixlore.dev>
References: <328498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328498#issuecomment-2239980158
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS, it should not be touched by the user at all. On non-NixOS, use nixGL.

From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3-image: add option to disable stb and modernize
Date: Mon, 21 Apr 2025 18:48:04 +0000
Message-ID: <400078.c2819244741@nixpkgs.nixlore.dev>
In-Reply-To: <400078@nixpkgs.nixlore.dev>
References: <400078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400078#issuecomment-2819244741
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, there might be some extra hints in the cmake:
https://github.com/libsdl-org/SDL_image/blob/264b2272c2078d7e853d71a538567b6be7fb02f5/CMakeLists.txt#L109-L111

But probably not, we are setting imageio...

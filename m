From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piper1-gpl: init at 1.3.0
Date: Tue, 15 Jul 2025 18:46:21 +0000
Message-ID: <425484.c3075003704@nixpkgs.nixlore.dev>
In-Reply-To: <425484@nixpkgs.nixlore.dev>
References: <425484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425484#issuecomment-3075003704
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@normalcea The main issue is actually the `ExternalProject_Add` function in the CMakeLists.txt, which forces me to need to hardcode these values, unlike FetchContent, which would allow me to override it nicely. Even if this espeak was stable, I would still need to do this hardcoding for as long as `ExternalProject_Add` is being used.

From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansel: init at unstable-2024-01-05
Date: Fri, 01 Dec 2023 06:51:29 +0000
Message-ID: <269971.c1835562514@nixpkgs.nixlore.dev>
In-Reply-To: <269971@nixpkgs.nixlore.dev>
References: <269971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269971#issuecomment-1835562514
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, some observations:

- Quick build (3m31s on old desktop running other stuff at the same time) :+1: 
- Did not pick up my Darktable settings :-1: 
- Very low contrast between text and backgrounds :-1:  :-1: ![image](https://github.com/NixOS/nixpkgs/assets/168301/f4978672-52d8-4c58-8447-718276a2b0af)
- Esc goes from darkroom to lighttable :+1: 
- Folder view by default :+1: 
- Unsorted folder view, at least while importing :-1: 
- Loads image in lighttable much faster than Darktable :+1: 
- Imported 50k+ images with no trouble :+1:
- Standard-looking window menu :+1: :+1: ![image](https://github.com/NixOS/nixpkgs/assets/168301/d675990a-85d4-48d6-89db-da607bffe222)
- Space is not assigned in darkroom?? :-1:

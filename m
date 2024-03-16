From: "mabl" <mabl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: Fix build
Date: Sat, 16 Mar 2024 17:02:20 +0000
Message-ID: <293618.c2002047026@nixpkgs.nixlore.dev>
In-Reply-To: <293618@nixpkgs.nixlore.dev>
References: <293618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293618#issuecomment-2002047026
X-GitHub-Login: mabl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this has broken orca-slicer, which has this [patch already applied](https://github.com/SoftFever/OrcaSlicer/blob/v1.9.1/src/libslic3r/MeshBoolean.cpp#L204)

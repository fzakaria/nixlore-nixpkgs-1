From: "debling" <debling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] excalidraw_export: bump nan version to fix build
Date: Thu, 17 Apr 2025 14:17:01 +0000
Message-ID: <383101.c2813099414@nixpkgs.nixlore.dev>
In-Reply-To: <383101@nixpkgs.nixlore.dev>
References: <383101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383101#issuecomment-2813099414
X-GitHub-Login: debling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I tested on `aarch64-darwin`, with `sandbox = true`, the build worked ✅.

Tested the program by exporting some excalidraw diagrams that I already have, it worked perfectly with SVG. For PDF, it requires the program `rsvg-convert` from the `librsvg` package. After installing librsvg on my env, PDF worked.

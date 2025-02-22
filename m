From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: remove references to opencl output in drivers output
Date: Sat, 22 Feb 2025 07:18:48 +0000
Message-ID: <384106.c2676067720@nixpkgs.nixlore.dev>
In-Reply-To: <384106@nixpkgs.nixlore.dev>
References: <384106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384106#issuecomment-2676067720
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is extremely fragile. If you want to get this in _right now_, it's better to do what I did in https://github.com/NixOS/nixpkgs/pull/383432 and move lib/gallium-pipe to the $drivers output instead.

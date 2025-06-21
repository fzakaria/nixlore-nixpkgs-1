From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.9.57 -> 0.9.58
Date: Sat, 21 Jun 2025 08:22:14 +0000
Message-ID: <417929.c2993457548@nixpkgs.nixlore.dev>
In-Reply-To: <417929@nixpkgs.nixlore.dev>
References: <417929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417929#issuecomment-2993457548
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One problem may then be that the build infers the system from the host it is running on, which in your case is capable of executing both x86 and arm. Not all builds succeed with binfmt emulation...

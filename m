From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: fix missing strptime build error
Date: Fri, 03 Jan 2025 15:46:34 +0000
Message-ID: <370448.c2569442747@nixpkgs.nixlore.dev>
In-Reply-To: <370448@nixpkgs.nixlore.dev>
References: <370448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370448#issuecomment-2569442747
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only commit required is `7d5094fb0a5245cb435afd3f3e8c35e2ecfe70fd` which I've included in this PR, I've already built this to confirm this indeed does fix the issue not sure the other one is needed as it wasn't required to fix the build afaict. I can replace it with a `fetchpatch` call.

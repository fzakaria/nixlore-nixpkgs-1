From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuJoCo: could not create window
Date: Fri, 03 Nov 2023 12:14:05 +0000
Message-ID: <262629.c1792332421@nixpkgs.nixlore.dev>
In-Reply-To: <262629@nixpkgs.nixlore.dev>
References: <262629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262629#issuecomment-1792332421
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on #262698, I found that using GLFW from nixpkgs, rather than letting mujoco build it solved the issue.

From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mujoco: improve derivations
Date: Fri, 07 Jun 2024 15:35:50 +0000
Message-ID: <317947.c2155081982@nixpkgs.nixlore.dev>
In-Reply-To: <317947@nixpkgs.nixlore.dev>
References: <317947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317947#issuecomment-2155081982
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed on both points. I wonder if we could even do some kind of cmake-fu to evaluate the dependency versions... something like `cmake metadata foo`? (I know nothing about cmake)

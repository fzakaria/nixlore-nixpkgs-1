From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-23.11 iteration 7 - 2024-04-04
Date: Fri, 05 Apr 2024 09:17:28 +0000
Message-ID: <301438.c2039300429@nixpkgs.nixlore.dev>
In-Reply-To: <301438@nixpkgs.nixlore.dev>
References: <301438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301438#issuecomment-2039300429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra is not loading the logs for me currently but I blindly guess we need https://github.com/NixOS/nixpkgs/commit/9db042bf9e22b485f7071ba8093a78a67f8b2889

The eventlet update was part of python-updates run. I don't know if it would cause many breakages in other libraries but because it is python, it is likely to happen and I don't have the capacity to deal with the outfall in stable, especially if 24.05 is right around the corner.

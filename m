From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages/ecm: add `python3` to `extraPropagatedBuildInputs`
Date: Sun, 21 Apr 2024 12:05:50 +0000
Message-ID: <305692.c2068019916@nixpkgs.nixlore.dev>
In-Reply-To: <305692@nixpkgs.nixlore.dev>
References: <305692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305692#issuecomment-2068019916
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, if you ask me, `find_package(Python3 COMPONENTS Interpreter REQUIRED)` should not be run unconditionally in that case, but perhaps there's some CMake stuff involved that I'm not familiar with.

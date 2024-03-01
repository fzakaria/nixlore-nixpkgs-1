From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etebase-server: add patch to support pydantic V2
Date: Fri, 01 Mar 2024 22:16:05 +0000
Message-ID: <292399.c1974008271@nixpkgs.nixlore.dev>
In-Reply-To: <292399@nixpkgs.nixlore.dev>
References: <292399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292399#issuecomment-1974008271
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, as `python-ldap` is a dependency of `etebase-server`, it does break the build. But interestingly only in `python312Packages`. I just checked, looks like the issue in #287179

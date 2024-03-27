From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: fix broken debug mode and dependency build type overriding
Date: Wed, 27 Mar 2024 15:02:21 +0000
Message-ID: <299364.c2023001255@nixpkgs.nixlore.dev>
In-Reply-To: <299364@nixpkgs.nixlore.dev>
References: <299364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299364#issuecomment-2023001255
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the qt6 build system already handles the standard `CMAKE_BUILD_TYPE` option, maybe we can just drop all these special handling?

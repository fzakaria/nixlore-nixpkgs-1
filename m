From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: fix broken debug mode and dependency build type overriding
Date: Sun, 28 Apr 2024 22:40:47 +0000
Message-ID: <299364.c2081683794@nixpkgs.nixlore.dev>
In-Reply-To: <299364@nixpkgs.nixlore.dev>
References: <299364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299364#issuecomment-2081683794
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying out an alternative version in https://github.com/NixOS/nixpkgs/pull/307573. As previously said, the current qt build system should be able to automatically set `-DQT_NO_DEBUG` according to `cmakeBuildType`, just need to double test.

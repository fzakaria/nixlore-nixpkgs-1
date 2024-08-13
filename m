From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skia: fix cross build
Date: Tue, 13 Aug 2024 14:41:52 +0000
Message-ID: <334339.r2235769622@nixpkgs.nixlore.dev>
In-Reply-To: <334339@nixpkgs.nixlore.dev>
References: <334339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334339#pullrequestreview-2235769622
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please, enable `strictDeps`. (Aids in avoiding to break cross compiling.)
(Add it before `nativeBuildInputs` attribute.)

From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl: 2.4.10 -> 2.4.11
Date: Sat, 30 Nov 2024 19:01:27 +0000
Message-ID: <360320.c2509142266@nixpkgs.nixlore.dev>
In-Reply-To: <360320@nixpkgs.nixlore.dev>
References: <360320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360320#issuecomment-2509142266
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just re 24.11: I thought it branched off a while back and was in a dedicated pre-release, backports-only branch, but you may know more about this of course.

But in general I think staging is probably a fine choice. If nothing else, it raises fewer questions with the people managing the build infra. And where's the rush? :)

@ofborg build sbcl.packages.iolib

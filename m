From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel_6: 6.4.0 -> 6.5.0
Date: Fri, 26 Apr 2024 18:55:13 +0000
Message-ID: <283480.c2079958899@nixpkgs.nixlore.dev>
In-Reply-To: <283480@nixpkgs.nixlore.dev>
References: <283480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283480#issuecomment-2079958899
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi folks, this PR broke `python3Packages.jaxlib` and consequnetly the rest of the JAX ecosystem. Could you please patch jaxlib or revert this?

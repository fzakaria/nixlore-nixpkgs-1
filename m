From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixVersions.nix_2_27: init (and refactor _2_26)
Date: Mon, 31 Mar 2025 17:22:29 +0000
Message-ID: <394957.c2766890083@nixpkgs.nixlore.dev>
In-Reply-To: <394957@nixpkgs.nixlore.dev>
References: <394957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394957#issuecomment-2766890083
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK @roberth and I talked about this some more. I am sad to see the keeping the files in sync go, and I think we should get back to that. On the other hand, I do see the benefit of letting Nixpkgs "go its own way" in terms of figuring out what the package set ought to look like here, just worrying about Nixpkgs conventions and the layering approved in RFCs. After we have two things which we are independently happy with (package set in Nix repo, package set in Nixpkgs repo), we can then re-approach automatically keeping in sync, e.g. for 25.05, knowing that we are reconciling things that people are already on board with.

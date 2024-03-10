From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.apsimx: fixed build
Date: Sun, 10 Mar 2024 14:09:37 +0000
Message-ID: <289818.c1987246286@nixpkgs.nixlore.dev>
In-Reply-To: <289818@nixpkgs.nixlore.dev>
References: <289818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289818#issuecomment-1987246286
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merge conflict solved. So in summary, the package needed `which` in the buildInputs, but users will need to provide APSIMX on their own. If that's ok for you this should be ready to merge.

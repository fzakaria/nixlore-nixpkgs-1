From: "robgssp" <robgssp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbclPackages.cl-autowrap: compile cl-autowrap/libffi
Date: Mon, 08 Jul 2024 00:30:57 +0000
Message-ID: <278663.c2212672364@nixpkgs.nixlore.dev>
In-Reply-To: <278663@nixpkgs.nixlore.dev>
References: <278663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278663#issuecomment-2212672364
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's not, cl-autowrap does currently build on aarch64 so this'll break anyone that uses it there. I'll take a look at the failure.

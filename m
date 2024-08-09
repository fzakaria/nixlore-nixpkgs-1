From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20240116.2 -> 20240722.0
Date: Fri, 09 Aug 2024 16:17:55 +0000
Message-ID: <331612.c2278303092@nixpkgs.nixlore.dev>
In-Reply-To: <331612@nixpkgs.nixlore.dev>
References: <331612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331612#issuecomment-2278303092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are using both the compiled variant and the source and since we build onnxruntime I think it is configuring gtest with abseil https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/onnxruntime/default.nix#L184-L187

I can't test this right now though...

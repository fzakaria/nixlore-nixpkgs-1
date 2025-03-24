From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Mon, 24 Mar 2025 02:41:31 +0000
Message-ID: <382756.c2746738934@nixpkgs.nixlore.dev>
In-Reply-To: <382756@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#issuecomment-2746738934
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nilp0inter , I think that there might be a use case that the user just want the firmware only. If so, my implementation will not take any time preparing cmake env and building the artifacts since the firmware binary is in the source tree.

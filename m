From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.12.1 -> 8.13.0
Date: Fri, 11 Apr 2025 06:22:46 +0000
Message-ID: <396200.c2795944006@nixpkgs.nixlore.dev>
In-Reply-To: <396200@nixpkgs.nixlore.dev>
References: <396200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396200#issuecomment-2795944006
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add this one as a patch; lix 2.92 and up experiences a serious regression without it: https://github.com/curl/curl/commit/5fbd78eb2dc4afbd8884e8eed27147fc3d4318f6

for details on our saga of pain see https://git.lix.systems/lix-project/lix/issues/662

From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix aarch64-darwin
Date: Thu, 08 Feb 2024 15:26:16 +0000
Message-ID: <287255.c1934366228@nixpkgs.nixlore.dev>
In-Reply-To: <287255@nixpkgs.nixlore.dev>
References: <287255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287255#issuecomment-1934366228
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this! Might it make sense to only apply the patch for darwin since the build seems to be just fine on other systems?

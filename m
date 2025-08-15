From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: nixos module uses deprecated --config-dir
Date: Fri, 15 Aug 2025 11:44:11 +0000
Message-ID: <288175.c3191325255@nixpkgs.nixlore.dev>
In-Reply-To: <288175@nixpkgs.nixlore.dev>
References: <288175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288175#issuecomment-3191325255
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak I don't think this error is caused by the `--config-dir` argument. While the option is deprecated it is still accepted.

Can you post the exact error you are seeing?

I created a new PR for the removal of deprecated options: https://github.com/NixOS/nixpkgs/pull/433966

From: "steinuil" <steinuil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk: gcloud alpha interactive fails with no module named 'grpc'
Date: Tue, 20 May 2025 13:57:32 +0000
Message-ID: <377779.c2894516613@nixpkgs.nixlore.dev>
In-Reply-To: <377779@nixpkgs.nixlore.dev>
References: <377779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377779#issuecomment-2894516613
X-GitHub-Login: steinuil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a duplicate of that issue, and I can confirm that adding `grpcio` to the list of packages in here does fix this one:

https://github.com/NixOS/nixpkgs/blob/32dd05c15752b3b1757f7b8f8fe3488130a339bf/pkgs/tools/admin/google-cloud-sdk/default.nix#L24-L35

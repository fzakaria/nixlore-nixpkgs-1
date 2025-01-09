From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.tensorflow
Date: Thu, 09 Jan 2025 05:52:19 +0000
Message-ID: <305827.c2579233314@nixpkgs.nixlore.dev>
In-Reply-To: <305827@nixpkgs.nixlore.dev>
References: <305827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305827#issuecomment-2579233314
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `distutils` issue seems to be fixed upstream, so tf needs to be bumped to pull those changes which would also fix the incompatibility with python 3.12 (`error: tensorflow-2.13.0 not supported for interpreter python3.12`).

@jyp @abbradar

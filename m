From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/generic/setup.sh: extract Make logic
Date: Tue, 26 Mar 2024 10:53:15 +0000
Message-ID: <298838.c2020111320@nixpkgs.nixlore.dev>
In-Reply-To: <298838@nixpkgs.nixlore.dev>
References: <298838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298838#issuecomment-2020111320
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a known issue that `singularity` currently fails to create images on aarch64-linux, and couldn't run images on all platforms (#295809).

@ofborg build singularity apptainer apptainer.tests

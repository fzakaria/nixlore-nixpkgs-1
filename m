From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starpls-bin: init at 0.1.14
Date: Sun, 09 Jun 2024 12:29:51 +0000
Message-ID: <312120.c2156513772@nixpkgs.nixlore.dev>
In-Reply-To: <312120@nixpkgs.nixlore.dev>
References: <312120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312120#issuecomment-2156513772
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The situation is a bit complicated. The upstream `starpls` uses Bazel for building, and the build process includes tools like `npm` and `protoc`. I currently don't have the energy to delve into these details (including the use of `buildBazelPackage`), so I chose to use the upstream binary files directly.

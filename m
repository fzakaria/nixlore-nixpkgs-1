From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeClosure: add `paths` pre-instantiation filtering and sorting
Date: Mon, 01 Apr 2024 18:22:09 +0000
Message-ID: <300722.c2030291575@nixpkgs.nixlore.dev>
In-Reply-To: <300722@nixpkgs.nixlore.dev>
References: <300722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300722#issuecomment-2030291575
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build tests.trivial-builders.references
@ofborg build tests.trivial-builders.writeClosure-union
@ofborg build apptainer.tests.image-hello-cowsay

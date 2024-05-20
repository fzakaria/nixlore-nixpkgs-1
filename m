From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_25.tests.pythonProtobuf: disable faulty test
Date: Mon, 20 May 2024 10:52:22 +0000
Message-ID: <312957.c2120197832@nixpkgs.nixlore.dev>
In-Reply-To: <312957@nixpkgs.nixlore.dev>
References: <312957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312957#issuecomment-2120197832
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead we will probably want to use the PyPI tarballs generated from the GitHub repo via bazel

I think what we rather want is to reproduce the python source in a simple derivation without Bazel. I think @GaetanLepage and I had looked into that at some point, only we went with trying to decipher the bazel scripts. These proved less than comprehensible. The PR you referenced includes a table ([rendered](https://md.someonex.net/s/LqtQb1mVr#)), maybe we can use that as a starting point.

I believe we should aim for a better transparency standard than pypi tarballs or bazel...

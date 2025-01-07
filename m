From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: foundationdb
Date: Tue, 07 Jan 2025 17:27:12 +0000
Message-ID: <370345.c2575855319@nixpkgs.nixlore.dev>
In-Reply-To: <370345@nixpkgs.nixlore.dev>
References: <370345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370345#issuecomment-2575855319
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the error from the log:
`Error copying file "/build/source/build/bindings/python/fdb/fdboptions.py" to "/build/source/build/bindingtester/tests/python/fdb/fdboptions.py".`
Not sure how that is related to the GCC bump, it looks more like /build is out of disk space (somewhat unlikely given the failure is reproducible though)

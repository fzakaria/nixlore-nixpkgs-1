From: "peterjc" <peterjc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Failure: `biopython`
Date: Mon, 15 Apr 2024 09:21:20 +0000
Message-ID: <292138.c2056353668@nixpkgs.nixlore.dev>
In-Reply-To: <292138@nixpkgs.nixlore.dev>
References: <292138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292138#issuecomment-2056353668
X-GitHub-Login: peterjc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a few NumPy 2.0 test incompatibilities to fix (due to their scalar repr changes), and then we want to release Biopython 1.84 which would include the libexpat fix (moving a close earlier):

https://github.com/biopython/biopython/commit/3f9bda7ef44f533dadbaa0de29ac21929bc0b2f1

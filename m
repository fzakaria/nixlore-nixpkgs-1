From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.scikit-learn on x86_64-darwin
Date: Tue, 19 Mar 2024 13:26:21 +0000
Message-ID: <297175.c2007174497@nixpkgs.nixlore.dev>
In-Reply-To: <297175@nixpkgs.nixlore.dev>
References: <297175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297175#issuecomment-2007174497
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this failure started https://github.com/NixOS/nixpkgs/issues/286458 when scipy was updated to 1.12. aarch64 works because the tests are disabled.

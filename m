From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.qiskit
Date: Mon, 24 Jun 2024 15:52:31 +0000
Message-ID: <306328.c2186895125@nixpkgs.nixlore.dev>
In-Reply-To: <306328@nixpkgs.nixlore.dev>
References: <306328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306328#issuecomment-2186895125
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under the hood the qiskit module now also runs rust during build. https://github.com/Qiskit/qiskit/tree/main/crates

Any ideas on how to best package this in Nix? 

I could not find a way to disable cargo, which will fail due to missing network connectivity.

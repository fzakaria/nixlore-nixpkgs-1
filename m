From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxsim: init at 0.4.36
Date: Thu, 23 Jan 2025 14:08:23 +0000
Message-ID: <376133.c2609903396@nixpkgs.nixlore.dev>
In-Reply-To: <376133@nixpkgs.nixlore.dev>
References: <376133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376133#issuecomment-2609903396
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package doesnt build as is. It tries to build onnx package in itself. Once i fix this i will squash the commits.

@acairncross Is there a way to use your onnx package derivation inside this package? If you can offer a suggestion that would be awesome.

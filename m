From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Tue, 15 Apr 2025 16:46:05 +0000
Message-ID: <398653.c2806828051@nixpkgs.nixlore.dev>
In-Reply-To: <398653@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#issuecomment-2806828051
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this change would make me instead get pocl that would be a bit inconvenient

Not worry, pocl is the nativeCheckInputs of pyopencl, you will not have pocl in your python-venv unless you explicitly declare pocl.
Also, install pocl in your nixos system does not set  OCL_ICD_VENDORS in your develop shell

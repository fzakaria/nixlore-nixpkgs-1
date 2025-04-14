From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Mon, 14 Apr 2025 22:38:36 +0000
Message-ID: <398653.c2803218749@nixpkgs.nixlore.dev>
In-Reply-To: <398653@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#issuecomment-2803218749
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin platform still broken, some tests fails on it. The roadmap to support darwin would be using ocl-icd in pyopncl and build pocl with app-sdk.

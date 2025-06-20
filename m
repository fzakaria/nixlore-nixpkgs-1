From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnxruntime: mark as broken on aarch64-linux
Date: Fri, 20 Jun 2025 16:41:16 +0000
Message-ID: <416434.c2992226111@nixpkgs.nixlore.dev>
In-Reply-To: <416434@nixpkgs.nixlore.dev>
References: <416434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416434#issuecomment-2992226111
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And [microsoft/onnxruntime#15650](https://github.com/microsoft/onnxruntime/issues/15650) Fix in https://github.com/microsoft/onnxruntime/pull/15661/files

@NickCao are you sure? That fixes a logging error.

https://github.com/microsoft/onnxruntime/issues/10038#issuecomment-2326649214 seems to be relevant to our issue.

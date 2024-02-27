From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.xxhash: init at 0.2
Date: Tue, 27 Feb 2024 19:20:58 +0000
Message-ID: <291851.c1967437861@nixpkgs.nixlore.dev>
In-Reply-To: <291851@nixpkgs.nixlore.dev>
References: <291851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291851#issuecomment-1967437861
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no general answer to this question. It depends how the libraries are linked together. In this particular case, according to your experiment, it seems that indeed the `xxHash` input must be propagated.

An other remark: it seems that build (or tests?) fails with OCaml < 4.07, so you might want to set the `minimalOCamlVersion` attribute to `"4.07"`.

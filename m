From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.xenstore: 2.3.0 -> 2.4.0
Date: Tue, 03 Jun 2025 23:44:40 +0000
Message-ID: <413745.c2937748545@nixpkgs.nixlore.dev>
In-Reply-To: <413745@nixpkgs.nixlore.dev>
References: <413745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413745#issuecomment-2937748545
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ulrikstrid Hello, can I have a question? This update (xenstore 2.4.0) [removes deprecated function](https://github.com/mirage/ocaml-xenstore/pull/55) `restrict`, but `ocamlPackages.xenstore-tool` is depends on it. I feel that applying the patch will be difficult because it involves a fundamental change. Would maintaining different versions of xenstore to resolve this issue? If not, would you suggest another solution? Unfortunately, [ocamlPackages.xenstore-tool](https://github.com/xapi-project/ocaml-xenstore-clients) doesn't accept issues.

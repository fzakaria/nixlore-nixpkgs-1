From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ex_doc: 0.34.1 -> 0.36.1
Date: Thu, 11 Jul 2024 18:13:01 +0000
Message-ID: <326025.c2223580142@nixpkgs.nixlore.dev>
In-Reply-To: <326025@nixpkgs.nixlore.dev>
References: <326025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326025#issuecomment-2223580142
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we actually want this update? We are using this package for `erlang_27` and the current supported version is 0.34.1 https://github.com/erlang/otp/blob/15dda70aaa53bc40dea793292c43c1c79d5403f1/make/ex_doc_vsn#L1

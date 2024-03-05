From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-options-doc: add option enableDiscardBuiltinOptions
Date: Tue, 05 Mar 2024 14:45:37 +0000
Message-ID: <293494.c1978936810@nixpkgs.nixlore.dev>
In-Reply-To: <293494@nixpkgs.nixlore.dev>
References: <293494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293494#issuecomment-1978936810
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about calling this flag `discardInternalOptions` or `includeInternalOptions ? true`.

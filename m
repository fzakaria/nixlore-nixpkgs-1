From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazon-q-cli: init at 1.7.2
Date: Sun, 22 Jun 2025 20:38:47 +0000
Message-ID: <390746.c2994437519@nixpkgs.nixlore.dev>
In-Reply-To: <390746@nixpkgs.nixlore.dev>
References: <390746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390746#issuecomment-2994437519
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, so this is why I had used protobuf_26:
https://github.com/aws/amazon-q-developer-cli-autocomplete/blob/42b16763d058013def4c785417554593871ec34e/crates/fig_proto/build.rs#L32

Investigating if I can bump it to a newer version for this package. Or ideally remove it if we no longer need to build the `fig_proto` package (hopefully).

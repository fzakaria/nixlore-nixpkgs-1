From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazon-q-cli: init at 1.7.2
Date: Sun, 22 Jun 2025 11:50:40 +0000
Message-ID: <390746.c2994146454@nixpkgs.nixlore.dev>
In-Reply-To: <390746@nixpkgs.nixlore.dev>
References: <390746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390746#issuecomment-2994146454
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jamesward do you remember why you specifically forced protobuf_26? We only have two packages that use it, and it fails to build on staging, so I'm looking into whether we can drop it, but it's difficult to tell when there's no recorded reason why it was explicitly used here.

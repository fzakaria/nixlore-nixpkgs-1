From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: avoid using unreadable inherited certificate bundle
Date: Tue, 17 Jun 2025 17:27:06 +0000
Message-ID: <401942.c2981200750@nixpkgs.nixlore.dev>
In-Reply-To: <401942@nixpkgs.nixlore.dev>
References: <401942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401942#issuecomment-2981200750
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a place where we can document the current state of NIX_SSL_CERT_FILE and friends, used to impurely pass cacerts (and proxy settings) around? I feel like this keeps changing, which makes it hard to understand and refactor certain things.

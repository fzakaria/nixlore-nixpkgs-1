From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-credential-manager fails with on runtime with "You must install .NET to run this application."
Date: Wed, 09 Oct 2024 11:43:22 +0000
Message-ID: <298080.c2402090782@nixpkgs.nixlore.dev>
In-Reply-To: <298080@nixpkgs.nixlore.dev>
References: <298080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298080#issuecomment-2402090782
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this _should_ still be a bug; `git-credential-manager configure` fundamentally doesn't work as it ought. Manually changing the configuration is a workaround, but it isn't a fix.

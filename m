From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lim/formats: support multi-doc YAML output
Date: Tue, 09 Sep 2025 11:39:07 +0000
Message-ID: <353081.c3270292902@nixpkgs.nixlore.dev>
In-Reply-To: <353081@nixpkgs.nixlore.dev>
References: <353081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353081#issuecomment-3270292902
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm abandoning this in favour of using `yq-go` which supports multi-doc and per-doc streams, in my flakes.

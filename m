From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-embassy: init at 0.3.4
Date: Mon, 17 Mar 2025 10:46:13 +0000
Message-ID: <386666.c2729038108@nixpkgs.nixlore.dev>
In-Reply-To: <386666@nixpkgs.nixlore.dev>
References: <386666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386666#issuecomment-2729038108
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think cargo-embassy itself builds fine but a project generated from the template doesn't, due to version constraints. I think this is unrelated to `cargo.lock`

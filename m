From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: grafana
Date: Sun, 29 Jun 2025 05:02:05 +0000
Message-ID: <420811.c3016312591@nixpkgs.nixlore.dev>
In-Reply-To: <420811@nixpkgs.nixlore.dev>
References: <420811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420811#issuecomment-3016312591
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this change broke it:

https://github.com/NixOS/nixpkgs/commit/0301045671b13618d4cc4da9d3fe361dee8cab97

That change appears to change the requirements to go 1.24.4, but nixos 25.05 only has 1.24.3.

nixos unstable is fine, that does have go 1.24.4.

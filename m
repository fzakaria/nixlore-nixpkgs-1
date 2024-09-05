From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo-lang: use nixpkgs openssl
Date: Thu, 05 Sep 2024 16:03:00 +0000
Message-ID: <339032.c2332117559@nixpkgs.nixlore.dev>
In-Reply-To: <339032@nixpkgs.nixlore.dev>
References: <339032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339032#issuecomment-2332117559
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually `openssl` + `Security` is a sign that something is using [`native-tls`](https://lib.rs/crates/native-tls) or similar.

From: "EricLBuehler" <EricLBuehler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: init at 0.1.18
Date: Tue, 11 Jun 2024 10:00:14 +0000
Message-ID: <319008.c2160330977@nixpkgs.nixlore.dev>
In-Reply-To: <319008@nixpkgs.nixlore.dev>
References: <319008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319008#issuecomment-2160330977
X-GitHub-Login: EricLBuehler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage glad to help! This is caused by an old version of our dependencies and not the Rust version. I just merged EricLBuehler/mistral.rs#419 (and also just released 0.1.17) which locks our Candle version, so any breaking changes do not affect mistral.rs.

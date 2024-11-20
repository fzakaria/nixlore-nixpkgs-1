From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinymist: 0.12.0 -> 0.12.4
Date: Wed, 20 Nov 2024 08:19:58 +0000
Message-ID: <357498.c2487854351@nixpkgs.nixlore.dev>
In-Reply-To: <357498@nixpkgs.nixlore.dev>
References: <357498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357498#issuecomment-2487854351
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quite a few changes there, what happened?

- The [darwin refactor](https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295) now automatically propagates the sdk things and we don't have to manually add them to `buildInputs`
- The recently added [fetchCargoVendor](https://github.com/NixOS/nixpkgs/pull/349360) allows us to get rid of our vendored `Cargo.lock`.

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinymist: 0.12.18 -> 0.12.20
Date: Thu, 20 Feb 2025 23:12:29 +0000
Message-ID: <383763.c2672915022@nixpkgs.nixlore.dev>
In-Reply-To: <383763@nixpkgs.nixlore.dev>
References: <383763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383763#issuecomment-2672915022
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> thread 'main' panicked at cargo-auditable/src/collect_audit_data.rs:79:9:
> cargo metadata failure: error: Package `tinymist-std v0.12.20 (/build/source/crates/tinymist-std)` does not have feature `wasm-bindgen`. It has an optional dependency with that name, but that dependency uses the "dep:" syntax in the features table, so it does not have an implicit feature with that name.
> ```

@Myriad-Dreamin are you aware of this compilation issue?
Could that be a problem on our side?

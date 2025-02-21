From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinymist: 0.12.18 -> 0.12.20
Date: Fri, 21 Feb 2025 09:57:48 +0000
Message-ID: <383763.c2674097657@nixpkgs.nixlore.dev>
In-Reply-To: <383763@nixpkgs.nixlore.dev>
References: <383763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383763#issuecomment-2674097657
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > syntax in the features table, so it does not have an implicit feature with that name.
> 
> It looks like not a compile error. Does this patch fix the bad cargo metadata?
> 
> ```diff
> - __web = ["dep:wasm-bindgen", "dep:js-sys"]
> + __web = ["wasm-bindgen", "js-sys"]
> ```

Indeed, this patch works great!
Thanks  a lot for your reactivity :)

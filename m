From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: HEMTT
Date: Fri, 29 Mar 2024 18:57:35 +0000
Message-ID: <299028.c2027613221@nixpkgs.nixlore.dev>
In-Reply-To: <299028@nixpkgs.nixlore.dev>
References: <299028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299028#issuecomment-2027613221
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone attempting this next:
there is a cargo dependency, which tries to fetch itself from the internet
https://github.com/acemod/arma3-wiki/blob/f59f5f2d7b0872feb01987ab777ae543b90af5c9/clients/rust/build.rs

I don't know how to go about patching a cargo dependency, so I'm giving up on this.

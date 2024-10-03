From: "dmarcoux" <dmarcoux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Elixir OTP varients
Date: Thu, 03 Oct 2024 16:51:38 +0000
Message-ID: <346181.c2391882875@nixpkgs.nixlore.dev>
In-Reply-To: <346181@nixpkgs.nixlore.dev>
References: <346181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346181#issuecomment-2391882875
X-GitHub-Login: dmarcoux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you look at https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/beam.section.md? 

If I remember correctly, I believe this is possible. For example `beam.packages.erlang_24.elixir_1_12` should give you Elixir 1.12 with OTP 24.

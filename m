From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: add `environmentFile` option
Date: Thu, 03 Jul 2025 05:38:26 +0000
Message-ID: <415394.c3030854743@nixpkgs.nixlore.dev>
In-Reply-To: <415394@nixpkgs.nixlore.dev>
References: <415394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415394#issuecomment-3030854743
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there anything else that might be set in the EnvironmentFile? I'm thinking about whether to add direct `services.oink.apiSecretFile` option(s) instead. One thing I dislike about EnvironmentFile is that it contains multiple secrets / key value data -- not so straight forward as a file with a single secret in it. (Also, systemd recommends [LoadCredential](https://systemd.io/CREDENTIALS/) over passing secrets through environment variables. But maybe oink needs an env var anyway?)

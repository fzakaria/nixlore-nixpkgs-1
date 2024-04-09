From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fernglas: init at 0.2.1
Date: Tue, 09 Apr 2024 23:00:36 +0000
Message-ID: <297416.c2046172416@nixpkgs.nixlore.dev>
In-Reply-To: <297416@nixpkgs.nixlore.dev>
References: <297416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297416#issuecomment-2046172416
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed users need some configuration, but this is described in the [documentation](https://wobcom.github.io/fernglas/unstable/configuration/index.html).

It can also be configured using environment variables, such as `FERNGLAS_COLLECTORS={} FERNGLAS_API__BIND="[::]:1234" fernglas `

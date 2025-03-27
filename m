From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ecoflow-exporter: init at 1.4.0
Date: Thu, 27 Mar 2025 20:27:38 +0000
Message-ID: <390594.r2723308978@nixpkgs.nixlore.dev>
In-Reply-To: <390594@nixpkgs.nixlore.dev>
References: <390594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390594#pullrequestreview-2723308978
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to add `versionCheckHook` ?

I notice that the `ldflags` doesn't pass the version, is it something we could implement? (there are many examples in `nixpkgs` already).

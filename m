From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libeufin: 0.13.0 -> 0.14.8
Date: Tue, 29 Apr 2025 09:07:42 +0000
Message-ID: <396776.c2838028420@nixpkgs.nixlore.dev>
In-Reply-To: <396776@nixpkgs.nixlore.dev>
References: <396776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396776#issuecomment-2838028420
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin failure looks like the usual Gradle issue affecting almost all packages in the sandbox. Try `sandbox = false`

You mean setting `sandbox = false` when building this, right? Isn't there a way to disable the sandbox for darwin in the derivation itself or somehow work around this?

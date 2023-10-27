From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Fri, 27 Oct 2023 11:47:21 +0000
Message-ID: <263295.c1782777619@nixpkgs.nixlore.dev>
In-Reply-To: <263295@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#issuecomment-1782777619
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mentioned [here](https://github.com/NixOS/nixpkgs/issues/263289#issuecomment-1779095900), the original idea behind `defaultPackages` was to gradually absorb things from `requiredPackages` one by one (checking that things do not break without them), allowing for them to be disabled by overriding `defaultPackages` and at the same time not breaking peoples setup (because they are still there by default).

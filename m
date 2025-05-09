From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Fri, 09 May 2025 08:58:41 +0000
Message-ID: <340136.c2865744076@nixpkgs.nixlore.dev>
In-Reply-To: <340136@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#issuecomment-2865744076
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man Here you have a commit on top/outside this PR that attempts to do this: https://github.com/nobodyinperson/nixpkgs/commit/7c6753cb9180d7c24ecd038300f57035e4f6c01b

I didn't test it as I don't have experience with httpd and the [examples in the manual](https://nixos.org/manual/nixos/stable/index.html#module-security-acme) seem needlessly complicated with apache httpd. I also didn't find any apache/httpd/acme nixos tests to run quickly and gave up as I don't have time for this now.

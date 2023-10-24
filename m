From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Tue, 24 Oct 2023 08:22:59 +0000
Message-ID: <262915.c1776747072@nixpkgs.nixlore.dev>
In-Reply-To: <262915@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#issuecomment-1776747072
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked into it and it looks like [it's a major pain](https://github.com/google/certificate-transparency-go) to set up a local CT server. This would require a separate set of commits and I think that's out of scope of this PR. However, if some certificate transparency server will be packaged for NixOS, it can be tested alongside Cert Spotter in one go.

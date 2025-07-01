From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Tue, 01 Jul 2025 16:00:56 +0000
Message-ID: <409797.c3024631058@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3024631058
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

h0nIg-tailscale is just my separate account used for obvious purpose, please ignore it as i accidentally switched the accounts

As said in the beginning, we need a list instead of a single identifier. If you REALLY want to have a single cpe, please use cpe version 2.2 which does not include a patch version / update attribute. I would love to see a list instead, which is more flexible and future oriented

@fricklerhandwerk can you please share some insights and/or requirements? Do you really want to parse cpeParts and postprocess or do you just want to upload the list of CPE for vulnerability pre-matching

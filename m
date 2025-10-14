From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: remove Slice from UPS shutdown service
Date: Tue, 14 Oct 2025 17:59:25 +0000
Message-ID: <389216.r3336859133@nixpkgs.nixlore.dev>
In-Reply-To: <389216@nixpkgs.nixlore.dev>
References: <389216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389216#pullrequestreview-3336859133
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I happened to come to the same conclusion, while looking into https://github.com/NixOS/nixpkgs/pull/450541, that Slice= must be removed for ups-killpower.service to be run at shutdown.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>

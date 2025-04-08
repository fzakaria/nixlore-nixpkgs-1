From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-staging: 10.4 -> 10.5
Date: Tue, 08 Apr 2025 13:54:17 +0000
Message-ID: <396610.c2786522775@nixpkgs.nixlore.dev>
In-Reply-To: <396610@nixpkgs.nixlore.dev>
References: <396610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396610#issuecomment-2786522775
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s a known issue (https://github.com/NixOS/nixpkgs/issues/321334) with Wine in nixpkgs. Because the timestamps don’t change, Wine doesn’t upgrade the prefix automatically. You have to do it manually.

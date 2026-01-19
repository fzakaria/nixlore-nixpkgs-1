From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: Add info output
Date: Mon, 19 Jan 2026 05:06:42 +0000
Message-ID: <271418.c3766423955@nixpkgs.nixlore.dev>
In-Reply-To: <271418@nixpkgs.nixlore.dev>
References: <271418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271418#issuecomment-3766423955
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I don't have the commit bit)

I don't think there is a reason to introduce a feature flag, as long there is no bootstrapping issues.
Also, since it causes mass rebuilds, this PR should target `staging`,

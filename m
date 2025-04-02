From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] go_1_22/buildGo122Module: remove
Date: Wed, 02 Apr 2025 15:11:43 +0000
Message-ID: <394017.c2772908248@nixpkgs.nixlore.dev>
In-Reply-To: <394017@nixpkgs.nixlore.dev>
References: <394017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394017#issuecomment-2772908248
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `grafana-agent` will be EOL on 2025-11-01, meaning it will be EOL within the support dates of the upcoming `25.05`. We should just drop it altogether. `grafana-agent` has a module and a test, not just the package. So I am fine with marking the package as broken in this PR and then I (or @flokli) do the actual removal and cleanup in a follow-up PR shortly after.
> 
> Thanks for the ping and all :)

I sent the cleanup PR at https://github.com/NixOS/nixpkgs/pull/395514. Thanks for the highlight!

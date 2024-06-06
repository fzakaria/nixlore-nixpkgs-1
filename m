From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grafana-alloy: init at 1.1.1
Date: Thu, 06 Jun 2024 15:43:11 +0000
Message-ID: <317741.c2152849168@nixpkgs.nixlore.dev>
In-Reply-To: <317741@nixpkgs.nixlore.dev>
References: <317741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317741#issuecomment-2152849168
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated this PR, fixed the darwin build by setting `proxyVendor = true`. Also noticed 1.1.1 is out since last week, so I updated it to that too and pushed to this PR.

I ran some smoketests locally, the web interface comes up and it accepts my old river config (from grafana-agent times), so things are looking fine.

I'd be fine to merging this in, but let's give @emilylange some time to also review this.

I was planning to continue with a NixOS module in a followup PR, either tomorrow or on the weekend, but no promises ;-)

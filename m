From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.budgie: Extend the test
Date: Tue, 19 Mar 2024 15:54:27 +0000
Message-ID: <296347.c2007556715@nixpkgs.nixlore.dev>
In-Reply-To: <296347@nixpkgs.nixlore.dev>
References: <296347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296347#issuecomment-2007556715
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The b-c-c test is probably flaky, considering that I didn't actually ensure the inputbox focused before typing https://hydra.nixos.org/build/253473303/nixlog/37, instead of another hacky `xdotool`, I guess I will just split the run dialog subtest out

Edit:  #297208

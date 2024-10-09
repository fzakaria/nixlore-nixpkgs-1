From: "chermnyx" <chermnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhk-agent: 4.1.0 -> 4.2.0
Date: Wed, 09 Oct 2024 15:59:44 +0000
Message-ID: <347433.c2402726785@nixpkgs.nixlore.dev>
In-Reply-To: <347433@nixpkgs.nixlore.dev>
References: <347433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347433#issuecomment-2402726785
X-GitHub-Login: chermnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you retest this: [#322940 (comment)](https://github.com/NixOS/nixpkgs/pull/322940#issuecomment-2195507035)

Sorry, I did not notice the previous PR and the issue

If I update the app with existing configuration in ~/.config/uhk-agent it works fine
If I remove the ~/.config/uhk-agent directory the issue reproduces

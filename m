From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: rewrite assert statements with debug info
Date: Wed, 02 Oct 2024 16:14:02 +0000
Message-ID: <345948.c2389073128@nixpkgs.nixlore.dev>
In-Reply-To: <345948@nixpkgs.nixlore.dev>
References: <345948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345948#issuecomment-2389073128
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm... it feels like this could be done with an additional library that could be used to subclass the Machine class and add such logic. This way it wouldn't further increase the existing complexity.

I don't understand what you're envisioning. Is it adding a `assert_equals` or `succeed_with_output_equals` to the Machine class, or to have the Machine class somehow rewrite the test script?

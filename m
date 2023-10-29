From: "lizelive" <lizelive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diffusers: init at 0.21.4
Date: Sun, 29 Oct 2023 14:52:04 +0000
Message-ID: <262469.c1784135228@nixpkgs.nixlore.dev>
In-Reply-To: <262469@nixpkgs.nixlore.dev>
References: <262469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262469#issuecomment-1784135228
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

need more details on that. is 1/3 passing is acceptable? Can I block out tests more finely then file level?
Can you share what deps you added for the tests?
most interesting tests have `@unittest.skipIf(torch_device != "cuda", "This test is supposed to run on GPU")` so im not sure what to do about that.

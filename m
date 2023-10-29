From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diffusers: init at 0.21.4
Date: Sun, 29 Oct 2023 15:19:30 +0000
Message-ID: <262469.c1784141819@nixpkgs.nixlore.dev>
In-Reply-To: <262469@nixpkgs.nixlore.dev>
References: <262469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262469#issuecomment-1784141819
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is 1/3 passing is acceptable?

Yes.

> Can I block out tests more finely then file level?
Can you share what deps you added for the tests?

> most interesting tests have @unittest.skipIf(torch_device != "cuda", "This test is supposed to run on GPU") so im not sure what to do about that.

Please read more documents.
for nixpkgs: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook-using-pytestcheckhook
for pytest: https://docs.pytest.org/en/7.4.x/

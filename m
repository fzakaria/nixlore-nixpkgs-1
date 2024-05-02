From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slumber: init at 1.0.1
Date: Thu, 02 May 2024 06:28:18 +0000
Message-ID: <308200.c2089710088@nixpkgs.nixlore.dev>
In-Reply-To: <308200@nixpkgs.nixlore.dev>
References: <308200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308200#issuecomment-2089710088
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work! Apologies for build failure posts, in regards

Darwin: I believe this will build suitably on darwin, but may require addition of buildInputs as described in [this Stack Overflow post](https://stackoverflow.com/questions/51161225/how-can-i-make-macos-frameworks-available-to-clang-in-a-nix-environment/51161923#51161923). Happy to validate these changes also once I get a moment.

Aarch64-linux built fine but failed on testing with `142 passed; 1 failed`; Specifically on `template::tests::test_chain_command_error::case_2_unknown_command`

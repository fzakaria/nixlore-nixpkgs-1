From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailutils: 3.18 -> 3.19, clean up
Date: Mon, 23 Jun 2025 12:41:40 +0000
Message-ID: <416667.c2996348718@nixpkgs.nixlore.dev>
In-Reply-To: <416667@nixpkgs.nixlore.dev>
References: <416667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416667#issuecomment-2996348718
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what do you want me to do here?

We have the `doInstallCheck = false;`, which is helpfully commented by `# fails` and a commit message of `mailutils: use checkInputs, make tests run, but disable, also cleanup` which tells me nothing.

And the LD_LIBRARY_PATH was added in the previously linked commit, but no explicit reason was given apart from the comment `# Provide libraries for mhn`.

I don't see why the onus is on me to prove that this would be bad to remove when the current situation is that no concrete reason for the workarounds was specified and the test suite passes with these changes in place for the major platforms I can test it on. I'm not going to do any more software archaeology on 8 years of code changes for this.

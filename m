From: "EricLBuehler" <EricLBuehler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: init at 0.1.18
Date: Sun, 30 Jun 2024 09:15:04 +0000
Message-ID: <319008.c2198493045@nixpkgs.nixlore.dev>
In-Reply-To: <319008@nixpkgs.nixlore.dev>
References: <319008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319008#issuecomment-2198493045
X-GitHub-Login: EricLBuehler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @TanvirOnGH, @GaetanLepage since version 0.1.18, we have added the Idefics 2 vision model and added the Gemma 2 model, as well as various optimizations, fixes, and improvements - but the APIs remain backwards compatible as per semver.
> 
> Thanks for the preview ! I am aware of the latest releases but didn't include them in this PR as we don't yet have Rust 1.79 in the `master` branch. If my testing were correct, 0.1.18 is the latest mistral-rs version that can work with Rust 1.78.

That makes sense. I just merged a PR to decrease our MSRV to 1.75.0, and we'll upload the new tag (it will be 0.1.25) in a day. I'll let you know here when we do that!

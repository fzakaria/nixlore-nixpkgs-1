From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: drop unused args, refactor darwin sdks
Date: Fri, 08 Nov 2024 16:45:02 +0000
Message-ID: <349052.c2465248875@nixpkgs.nixlore.dev>
In-Reply-To: <349052@nixpkgs.nixlore.dev>
References: <349052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349052#issuecomment-2465248875
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @emilazy, thanks a lot for the review ! I intentionally delayed this PR until the `apple-sdk` arrived in master. I tested this with `Phi-3.5-mini-instruct-IQ2_M.gguf`, and it uses Metal when running, so everything LGTM. But, I'm not exactly sure how the new `apple-sdk` pattern works or how it's supposed to be used, so please take a second look! *(Also where could I learn more about this new `apple-sdk` pattern?)*

While I have your attention, I would like to ask a question regarding https://github.com/NixOS/nixpkgs/pull/333546

Does the new `apple-sdk` pattern allow building Xcode projects, or is that still not possible? 
- If *it is* possible, can you point me to a resource? 
- If *it is not* possible, will it be possible in the future?

There are some other macOS GUI programs that are open source, and I would love to have them built from source.

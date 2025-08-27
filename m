From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.4.1
Date: Wed, 27 Aug 2025 18:47:04 +0000
Message-ID: <400941.c3229361012@nixpkgs.nixlore.dev>
In-Reply-To: <400941@nixpkgs.nixlore.dev>
References: <400941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400941#issuecomment-3229361012
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hzeller Right. I am not a bazel user myself, but the lack of a response by maintainer, the PRs age and the number of positive reviews and upvotes make me believe we are better of merging this.

It would be nice if one of you could look into the failing test on x86_64-darwin.
@boltzmannrain Could you do that? Or adapt the meta platforms list, so that we don't end up with a test failure here? I would currently have to bypass merge rules to merge, which I'd like to avoid.

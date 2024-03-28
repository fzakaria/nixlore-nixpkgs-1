From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: fix applying of our `STATIC_ROOT_PATH` patch
Date: Thu, 28 Mar 2024 22:19:30 +0000
Message-ID: <299811.c2026231113@nixpkgs.nixlore.dev>
In-Reply-To: <299811@nixpkgs.nixlore.dev>
References: <299811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299811#issuecomment-2026231113
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunarLambda: The turnover time depends on the amount of rebuilds CI needs to do, and if any tests fail the channel does not advance at all (good!). I don't know if the channel lag time is tracked anywhere, but I think it is an interesting metric.

You can track this specific PR here though: https://nixpk.gs/pr-tracker.html?pr=299811

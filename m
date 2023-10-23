From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium{Beta,Dev},google-chrome-{beta,dev}: drop
Date: Mon, 23 Oct 2023 20:44:53 +0000
Message-ID: <261870.c1775991337@nixpkgs.nixlore.dev>
In-Reply-To: <261870@nixpkgs.nixlore.dev>
References: <261870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261870#issuecomment-1775991337
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nanotwerp^
Chrome and Chromium are very different in nixpkgs.
Chrome is essentially a wrapper around the official binary release from Google, while Chromium is built from source, leveraging a fairly complex built-process.

I am not quite sure if you are asking how to override the version from within nixpkgs, e.g. for a PR, or as a consumer/user of nixpkgs.
And, e.g. if what you are trying to accomplish is using an older or newer version than in nixpkgs.

Either way, I would suggest that you create a new issue instead, so we don't end up creating a huge thread here, related to, but not quite the topic of this PR.

Thank you very much :)

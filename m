From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocketbase: add passthru.updateScript
Date: Thu, 30 Nov 2023 09:49:52 +0000
Message-ID: <266464.c1833426608@nixpkgs.nixlore.dev>
In-Reply-To: <266464@nixpkgs.nixlore.dev>
References: <266464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266464#issuecomment-1833426608
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a patch update. While giving maintainers some time for reviews is certainly something you should do with patch updates aswell, this can be in conflict with getting things merged because maintainers are sadly often unresponsive. 

Without prior experience with you guys, it's very hard for a committer to judge whether you'd answer any time soon. If @drupol had known you guys are actually still maintaining this package, they would have likely waited for you to test and approve :)

Additionally, r-ryanttm was just simply faster in getting .4 out. You should see this as a benefit as it saves you a little work too.

@thilobillerbeck just rebase your commit to only add the test script. That should be a very low-risk uncontroversial change and it's slightly cleaner to do that in a separate PR anyways.

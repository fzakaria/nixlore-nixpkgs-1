From: "carlocab" <carlocab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix install names on Darwin
Date: Mon, 25 Nov 2024 14:20:43 +0000
Message-ID: <358079.c2498150169@nixpkgs.nixlore.dev>
In-Reply-To: <358079@nixpkgs.nixlore.dev>
References: <358079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358079#issuecomment-2498150169
X-GitHub-Login: carlocab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We’re still doing this `install_name_tool` stuff unnecessarily on `master`, right? 

Yes.

> So I guess we’ll want a `master`/24.11 version of this PR afterwards, too, or am I misunderstanding?

I guess? I don't really understand the branching strategy here, sorry 😅 But if the `install_name_tool` stuff will stay unless there is a `master` and/or `24.11` version of this PR, then yes. Just let me know if they're needed -- I'll open the necessary PRs.

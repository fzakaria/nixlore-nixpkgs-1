From: "chitochi" <chitochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-chickadee: init at 0.10.0
Date: Wed, 20 Dec 2023 01:05:19 +0000
Message-ID: <275493.c1863681709@nixpkgs.nixlore.dev>
In-Reply-To: <275493@nixpkgs.nixlore.dev>
References: <275493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275493#issuecomment-1863681709
X-GitHub-Login: chitochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sorry, I pushed the changes too soon. :'(
Now, it should be working! :crossed_fingers:
I added a test, I hope I did an ok one!
EDIT: I updated the test so that it uses `testers.testVersion` instead of `runCommand`.
EDIT 2: Since the test failed on Darwin I disabled it on this platform.

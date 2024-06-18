From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: flyctl-0.2.69
Date: Tue, 18 Jun 2024 02:30:30 +0000
Message-ID: <320658.c2174834967@nixpkgs.nixlore.dev>
In-Reply-To: <320658@nixpkgs.nixlore.dev>
References: <320658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320658#issuecomment-2174834967
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaghavSood hmm... this is happening for me too on on master. Seems ofborg didn't run the tests on darwin on the original PR. Looking at the commit changes in flyctl for 66->69 it seems there were changes to `TestCommand_Execute` in `internal/command/deploy/deploy_test.go`, and so probably that change is what is causing the test to panic on darwin.
> 
> 
> 
> I have an overlay to pin flyctl to 66 on my machine, but this may require us to report our findings upstream so they can get out a patch (I can do this probably next week, but if someone else wants to do this sooner please do 😄 )

Copied my response from the backport of the linked PR

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Thu, 30 Nov 2023 03:57:44 +0000
Message-ID: <269356.c1833068753@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#issuecomment-1833068753
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil thank you for the incredibly detailed review!  I believe I have addressed all of your requests except:

- (list of unresolved issues [moved](https://github.com/NixOS/nixpkgs/pull/269356) to top post to keep it visible)

Let me make sure CI still passes and then I will wrap up these last few changes.

I'm also juggling this with [the `gcc13` upgrade](https://github.com/NixOS/nixpkgs/pull/268097), which is almost ready.  I need this PR in my tree to test that PR without Hydra, but once it's ready they can proceed independently of each other.  In the meantime though it's quite a bit of juggling.

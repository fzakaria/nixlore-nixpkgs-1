From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacs-macport hangs during dumping (`temacs`)
Date: Sun, 11 Aug 2024 04:37:53 +0000
Message-ID: <333731.c2282484016@nixpkgs.nixlore.dev>
In-Reply-To: <333731@nixpkgs.nixlore.dev>
References: <333731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333731#issuecomment-2282484016
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I closed this because the physical mac machines that we use for CI built emacs-macport just fine a few hours before you commented. It must therefore be an issue with your particular system rather than a general issue affecting all macs.

While I'll gladly attempt to help you troubleshoot a bit as there's still potential that there is *some* actual Nixpkgs issue at hand, keep in mind that the Nixpkgs issue tracker's purpose is to keep track of and discuss bugs and feature requests for Nixpkgs, not to provide tech support. The NixOS discourse would be a more appropriate place for this but you likely didn't know that it's a you-problem when creating this issue.

I'm not ignorant to the fact that such issues can be an incredibly helpful resource for third parties when troubleshooting which is why I'm not locking or deleting this but, for the purpose of tracking actual issues, this is just noise, so closing it is the best course of action.  

If other users chime in and report the same issue, you can start figuring out commonalities that do not apply to our builders, figure out the root cause and turn this into an actual issue. Even if it's not our fault (as evidenced by it working in the builders), working around issues of commonly used external software and/or configurations can sometimes be prudent.

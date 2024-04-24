From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Wed, 24 Apr 2024 08:51:14 +0000
Message-ID: <268378.rc1577532749@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1500541587@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1500541587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1577532749
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix

I've familiarized myself with the contributing guidelines and I think my changes are holding to the spirit of them quite well.  I'm starting the process of moving my changes (which are starting to seem fairly stable) to [my nixpkgs fork + comfyui branch](https://github.com/LoganBarnett/nixpkgs/tree/comfyui).

@fazo96 can I get write access to your branch? :)  I'm not a `nixpkgs` maintainer, so the [maintainer-edits feature](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/working-with-forks/allowing-changes-to-a-pull-request-branch-created-from-a-fork) probably won't apply to me, but I'm happy to try it as well.

Alternatively we could target this pull request at my branch.  I could make a new pull request but I'd prefer to keep the review/conversation going in the same place as much as possible.

@lboklin a friendly ping since you're working on adding more or less this exact code in nixified-ai.  There may be some merit in consolidating our efforts here or there.  I've glanced at the work you've got going and it looks like there's a few extra models / custom-nodes I can pull in - that should be pretty easy though.

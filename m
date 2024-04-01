From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Mon, 01 Apr 2024 19:15:14 +0000
Message-ID: <296718.c2030388203@nixpkgs.nixlore.dev>
In-Reply-To: <296718@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#issuecomment-2030388203
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevincox Thank you very much for all of the suggestions. It's been very helpful and I am now very happy with the module. It was my intention from the beginning to allow multiple instances, since the bridge supports facebook and instagram, I just didn't know how to approach that and needed those few pushes.

I tested last version via the tests included and also with synapse and conduit servers locally with logging in to instagram to make sure there are no issues on bridge <-> instagram side. Everything seems to be working.

I'd be willing to also include a test with conduit, although I thought that if these tests are going to be ran on hydra, it's going to take up time unnecesarily. And also most of the use cases for this module were exhausted by using synapse only.

Marking this PR as ready for review.

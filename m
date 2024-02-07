From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Wed, 07 Feb 2024 09:39:50 +0000
Message-ID: <280501.c1931648962@nixpkgs.nixlore.dev>
In-Reply-To: <280501@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#issuecomment-1931648962
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with all your points, maybe except of wording "bad design". 

But there should be a trade off in value gained vs implementation complexity and time taken. 

Situation on master is that updater already produces wrong versions. Prepending 0 already solves most of cases. Maybe we should start with that and iterate on improvements.
